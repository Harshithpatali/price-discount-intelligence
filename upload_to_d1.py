"""Import locally generated scraper CSV files into the configured remote D1 database.

The importer targets the tracker's namespaced tracker_* tables. This is important:
the D1 database may also contain older products/listings tables from another schema.
"""
from __future__ import annotations

import argparse
import csv
import hashlib
import re
import subprocess
from pathlib import Path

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


def stable_id(prefix: str, value: str) -> str:
    """Create deterministic text IDs compatible with tracker_* tables."""
    return prefix + hashlib.sha256(value.encode("utf-8")).hexdigest()[:32]


def parse_price(value: object) -> float | None:
    if value is None:
        return None
    match = re.search(r"\d+(?:,\d{3})*(?:\.\d+)?", str(value))
    if not match:
        return None
    return float(match.group().replace(",", ""))


def parse_rating(value: object) -> float | None:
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
    """Read scraper CSV rows, recovering unquoted commas inside product titles."""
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
                row = [row[0], ",".join(row[1:-3]), *row[-3:]]
            elif len(row) < 5:
                row = row + [""] * (5 - len(row))

            site, title, raw_price, raw_rating, raw_url = [
                field.strip() for field in row
            ]
            price = parse_price(raw_price)
            rating = parse_rating(raw_rating)
            site = site.casefold()
            if (
                not site or not title or price is None or price <= 0
                or not re.fullmatch(r"[a-z0-9][a-z0-9_-]{0,49}", site)
            ):
                print(
                    f"Skipping invalid row in {path.name}:{line_number}: "
                    f"{title[:70]}"
                )
                continue

            normalized = normalize_title(title)
            url = raw_url or None
            listing_key = url or f"{site}|{normalized}"
            records.append({
                "site": site,
                "title": title,
                "normalized_title": normalized,
                "product_id": stable_id("p_", normalized),
                "listing_id": stable_id("l_", f"{site}|{listing_key}"),
                "observation_id": "",
                "price": price,
                "rating": rating,
                "url": url,
                "listing_key": listing_key,
            })
    return records


def build_sql(file_records: list[tuple[str, str, list[dict[str, object]]]]) -> str:
    """Build repeat-safe SQL targeting the existing tracker_* schema."""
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
        for item in records:
            product_id = quote_sql(item["product_id"])
            listing_id = quote_sql(item["listing_id"])
            listing_key = quote_sql(item["listing_key"])
            marketplace = quote_sql(item["site"])
            statements.append(
                """
                INSERT OR IGNORE INTO tracker_products (id, title)
                VALUES ({product_id}, {title});
                """.format(
                    product_id=product_id,
                    title=quote_sql(item["title"]),
                )
            )
            statements.append(
                """
                INSERT INTO tracker_marketplace_listings
                    (id, product_id, marketplace, external_id, product_url)
                VALUES (
                    {listing_id}, {product_id}, {marketplace},
                    {listing_key}, {url}
                )
                ON CONFLICT(marketplace, external_id) DO UPDATE SET
                    product_id = excluded.product_id,
                    product_url = COALESCE(
                        excluded.product_url,
                        tracker_marketplace_listings.product_url
                    );
                """.format(
                    listing_id=listing_id,
                    product_id=product_id,
                    marketplace=marketplace,
                    listing_key=listing_key,
                    url=quote_sql(item["url"]),
                )
            )
            observation_id = quote_sql(
                stable_id("o_", f"{file_hash}|{item['listing_key']}")
            )
            statements.append(
                "INSERT OR IGNORE INTO price_observation_imports "
                "(file_hash, listing_key) VALUES "
                f"({quote_sql(file_hash)}, {listing_key});"
            )
            statements.append(
                """
                INSERT OR IGNORE INTO tracker_price_observations
                    (id, listing_id, observed_at, current_price, currency)
                SELECT {observation_id}, id, CURRENT_TIMESTAMP, {price}, 'INR'
                FROM tracker_marketplace_listings
                WHERE marketplace = {marketplace}
                  AND external_id = {listing_key}
                  AND changes() = 1;
                """.format(
                    observation_id=observation_id,
                    price=item["price"],
                    marketplace=marketplace,
                    listing_key=listing_key,
                )
            )
    return "\n".join(statements) + "\n"


def _execute_remote_sql(sql_file: Path) -> None:
    command = (
        f'npx --yes wrangler@4 --config "{CONFIG}" '
        f'd1 execute {DATABASE} --remote --yes --file "{sql_file}"'
    )
    subprocess.run(command, cwd=ROOT, check=True, shell=True)


def run_wrangler(sql_file: Path) -> None:
    if not CONFIG.is_file():
        raise FileNotFoundError(
            f"Missing {CONFIG.name}. Pull the latest repository changes first."
        )
    schema_file = ROOT / "cloudflare" / "schema.sql"
    if not schema_file.is_file():
        raise FileNotFoundError(f"Missing D1 schema: {schema_file}")

    print("Checking/creating the tracker D1 schema...")
    _execute_remote_sql(schema_file)
    print("Importing CSV observations...")
    _execute_remote_sql(sql_file)


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Import local scraper CSV files into Cloudflare D1."
    )
    parser.add_argument(
        "--csv", action="append", dest="csv_files",
        help="CSV path (repeat this option to import multiple files).",
    )
    parser.add_argument(
        "--dry-run", action="store_true",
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
