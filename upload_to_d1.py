"""Import locally generated scraper CSV files into the configured remote D1 database.

Run:
    python upload_to_d1.py
    python upload_to_d1.py --csv results_mobile.csv --csv results_wireless_mouse.csv

The uploader uses Wrangler's existing login (wrangler login). It does not need
Cloudflare credentials in this repository or in a local .env file.
"""
from __future__ import annotations

import argparse
import csv
import hashlib
import re
import subprocess
from pathlib import Path
from typing import Iterable

ROOT = Path(__file__).resolve().parent
CONFIG = ROOT / "wrangler.toml"
DATABASE = "DB"
DEFAULT_CSVS = ("results_mobile.csv", "results_wireless_mouse.csv")
SQL_OUTPUT = ROOT / "cloudflare" / "import_generated.sql"
REQUIRED_COLUMNS = {"site", "title", "price", "rating", "url"}


def quote_sql(value: object | None) -> str:
    """Return a safely single-quoted SQLite literal."""
    if value is None:
        return "NULL"
    return "'" + str(value).replace("'", "''") + "'"


def parse_price(value: object) -> float | None:
    """Parse INR values such as '₹1,299', '1,299.50' or '1299'."""
    if value is None:
        return None
    cleaned = str(value).replace(",", "")
    match = re.search(r"\d+(?:\.\d+)?", cleaned)
    return float(match.group()) if match else None


def parse_rating(value: object) -> float | None:
    """Parse ratings such as '4.2 out of 5 stars'."""
    if value is None:
        return None
    match = re.search(r"(?<!\d)([1-5](?:\.\d+)?)", str(value))
    if not match:
        return None
    rating = float(match.group(1))
    return rating if 0 <= rating <= 5 else None


def normalize_title(value: str) -> str:
    return " ".join(value.casefold().split())


def read_csv_records(path: Path) -> list[dict[str, object]]:
    """Read scraper CSV rows, recovering unquoted commas inside product titles.

    The scraper writes five columns. If a title contains unquoted commas, the
    CSV parser returns extra fields; the final three fields still represent
    price, rating and URL, so the title can be safely reassembled.
    """
    records: list[dict[str, object]] = []
    with path.open("r", encoding="utf-8-sig", newline="") as handle:
        reader = csv.reader(handle)
        try:
            header = [column.strip().casefold() for column in next(reader)]
        except StopIteration:
            raise ValueError(f"{path.name} is empty") from None

        missing = REQUIRED_COLUMNS.difference(header)
        if missing:
            raise ValueError(
                f"{path.name} is missing required CSV columns: {sorted(missing)}"
            )
        if len(header) != 5:
            raise ValueError(
                f"{path.name} must have exactly these five columns: "
                "site,title,price,rating,url"
            )

        for line_number, row in enumerate(reader, start=2):
            if not row or not any(field.strip() for field in row):
                continue

            if len(row) > 5:
                # Recover a title containing unquoted commas.
                row = [row[0], ",".join(row[1:-3]), *row[-3:]]
            elif len(row) < 5:
                row = row + [""] * (5 - len(row))

            site, title, raw_price, raw_rating, raw_url = [
                field.strip() for field in row
            ]
            price = parse_price(raw_price)
            rating = parse_rating(raw_rating)
            if not site or not title or price is None or price <= 0:
                print(
                    f"Skipping invalid row in {path.name}:{line_number}: "
                    f"{title[:70]}"
                )
                continue

            normalized = normalize_title(title)
            url = raw_url or None
            listing_key = url or f"{site.casefold()}|{normalized}"
            records.append({
                "site": site.casefold(),
                "title": title,
                "normalized_title": normalized,
                "price": price,
                "rating": rating,
                "url": url,
                "listing_key": listing_key,
                "source_file": path.name,
            })

    return records


def build_sql(file_records: list[tuple[str, str, list[dict[str, object]]]]) -> str:
    """Build idempotent SQL; identical CSV bytes are imported only once."""
    statements = [
        "PRAGMA foreign_keys = ON;",
        """
        CREATE TABLE IF NOT EXISTS csv_imports (
            file_hash TEXT PRIMARY KEY,
            source_file TEXT NOT NULL,
            rows_imported INTEGER NOT NULL,
            imported_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
        );
        """,
        """
        CREATE TABLE IF NOT EXISTS price_observation_imports (
            file_hash TEXT NOT NULL,
            listing_key TEXT NOT NULL,
            imported_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
            PRIMARY KEY (file_hash, listing_key)
        );
        """,
    ]

    for file_hash, source_file, records in file_records:
        statements.append(
            "INSERT OR IGNORE INTO csv_imports "
            "(file_hash, source_file, rows_imported) VALUES "
            f"({quote_sql(file_hash)}, {quote_sql(source_file)}, {len(records)});"
        )
        # changes() is evaluated immediately after INSERT OR IGNORE. This
        # records a collection run only for a previously unseen file.
        statements.append(
            "INSERT INTO collection_runs (source_file, rows_imported) "
            f"SELECT {quote_sql(source_file)}, {len(records)} "
            "WHERE changes() = 1;"
        )

        for item in records:
            normalized = quote_sql(item["normalized_title"])
            listing_key = quote_sql(item["listing_key"])
            statements.append(
                "INSERT OR IGNORE INTO products (normalized_title) "
                f"VALUES ({normalized});"
            )
            statements.append(
                """
                INSERT INTO marketplace_listings
                    (product_id, marketplace, listing_key, title, url)
                VALUES (
                    (SELECT product_id FROM products
                     WHERE normalized_title = {normalized}),
                    {marketplace}, {listing_key}, {title}, {url}
                )
                ON CONFLICT(listing_key) DO UPDATE SET
                    product_id = excluded.product_id,
                    marketplace = excluded.marketplace,
                    title = excluded.title,
                    url = COALESCE(excluded.url, marketplace_listings.url),
                    last_seen_at = CURRENT_TIMESTAMP;
                """.format(
                    normalized=normalized,
                    marketplace=quote_sql(item["site"]),
                    listing_key=listing_key,
                    title=quote_sql(item["title"]),
                    url=quote_sql(item["url"]),
                )
            )
            statements.append(
                "INSERT OR IGNORE INTO price_observation_imports "
                "(file_hash, listing_key) VALUES "
                f"({quote_sql(file_hash)}, {listing_key});"
            )
            # Only create a price observation when the import marker was new.
            statements.append(
                """
                INSERT INTO price_observations
                    (listing_id, price, rating, source_file)
                SELECT listing_id, {price}, {rating}, {source_file}
                FROM marketplace_listings
                WHERE listing_key = {listing_key}
                  AND changes() = 1;
                """.format(
                    price=item["price"],
                    rating=(
                        str(item["rating"])
                        if item["rating"] is not None else "NULL"
                    ),
                    source_file=quote_sql(source_file),
                    listing_key=listing_key,
                )
            )

    return "\n".join(statements) + "\n"


def _execute_remote_sql(sql_file: Path) -> None:
    # Windows requires cmd.exe to launch the npx.cmd shim.
    command = (
        f'npx --yes wrangler --config "{CONFIG}" '
        f'd1 execute {DATABASE} --remote --yes --file "{sql_file}"'
    )
    subprocess.run(
        ["cmd.exe", "/d", "/s", "/c", command],
        cwd=ROOT,
        check=True,
    )


def run_wrangler(sql_file: Path) -> None:
    if not CONFIG.is_file():
        raise FileNotFoundError(
            f"Missing {CONFIG.name}. Pull the latest repository changes first."
        )
    schema_file = ROOT / "cloudflare" / "schema.sql"
    if not schema_file.is_file():
        raise FileNotFoundError(f"Missing D1 schema: {schema_file}")

    # Safe to repeat: schema.sql uses CREATE TABLE/INDEX IF NOT EXISTS.
    print("Checking/creating the D1 schema...")
    _execute_remote_sql(schema_file)
    print("Importing CSV observations...")
    _execute_remote_sql(sql_file)


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Import local scraper CSV files into Cloudflare D1."
    )
    parser.add_argument(
        "--csv",
        action="append",
        dest="csv_files",
        help="CSV path (repeat this option to import multiple files).",
    )
    parser.add_argument(
        "--dry-run",
        action="store_true",
        help="Generate the SQL file without sending it to Cloudflare.",
    )
    args = parser.parse_args()

    input_paths = [
        Path(value) if Path(value).is_absolute() else ROOT / value
        for value in (args.csv_files or DEFAULT_CSVS)
    ]
    file_records: list[tuple[str, str, list[dict[str, object]]]] = []

    for path in input_paths:
        if not path.is_file():
            print(f"CSV not found, skipping: {path}")
            continue
        records = read_csv_records(path)
        file_hash = hashlib.sha256(path.read_bytes()).hexdigest()
        print(f"Read {len(records)} valid rows from {path.name}")
        file_records.append((file_hash, path.name, records))

    if not file_records or not any(records for _, _, records in file_records):
        raise SystemExit("No valid CSV records found. Nothing to upload.")

    SQL_OUTPUT.parent.mkdir(parents=True, exist_ok=True)
    SQL_OUTPUT.write_text(build_sql(file_records), encoding="utf-8")
    total = sum(len(records) for _, _, records in file_records)
    print(f"Prepared {total} price observations in {SQL_OUTPUT.name}.")

    if args.dry_run:
        print("Dry run: SQL generated; no Cloudflare request was made.")
        return

    print(f"Uploading to the remote D1 database using binding {DATABASE}...")
    run_wrangler(SQL_OUTPUT)
    print("Wrangler completed. Run the verification queries in the README.")


if __name__ == "__main__":
    main()
