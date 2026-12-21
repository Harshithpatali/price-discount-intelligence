
import csv
import re
import subprocess
from datetime import datetime, timezone
from pathlib import Path

from rich_click import command


ROOT = Path(__file__).resolve().parent
DATABASE = "price-discount-intelligence"
SQL_OUTPUT = ROOT / "cloudflare" / "import_generated.sql"


def sql(value):
    """Safely quote a value for SQLite SQL."""
    if value is None:
        return "NULL"
    return "'" + str(value).replace("'", "''") + "'"


def parse_price(value):
    if not value:
        return None
    match = re.search(r"[\d,]+(?:\.\d+)?", value.replace(",", ""))
    return float(match.group()) if match else None


def parse_rating(value):
    if not value:
        return None
    match = re.search(r"\d+(?:\.\d+)?", value)
    return float(match.group()) if match else None


def normalize_title(value):
    return " ".join((value or "").lower().split())


def load_csv(path):
    records = []
    with path.open("r", encoding="utf-8-sig", newline="") as file:
        reader = csv.DictReader(file)
        required = {"site", "title", "price", "rating", "url"}

        if not reader.fieldnames or not required.issubset(reader.fieldnames):
            raise ValueError(
                f"{path.name} must contain columns: {sorted(required)}"
            )

        for row in reader:
            site = (row.get("site") or "").strip().lower()
            title = (row.get("title") or "").strip()
            price = parse_price(row.get("price"))
            rating = parse_rating(row.get("rating"))
            url = (row.get("url") or "").strip() or None

            if not site or not title or price is None:
                print(f"Skipping invalid row in {path.name}: {title[:60]}")
                continue

            normalized = normalize_title(title)
            listing_key = url or f"{site}|{normalized}"

            records.append({
                "site": site,
                "title": title,
                "normalized": normalized,
                "price": price,
                "rating": rating,
                "url": url,
                "listing_key": listing_key,
                "source_file": path.name,
            })

    return records


def build_sql(records):
    statements = []

    for item in records:
        statements.append(
            "INSERT OR IGNORE INTO products (normalized_title) "
            f"VALUES ({sql(item['normalized'])});"
        )

        statements.append(
            """
            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = {normalized}),
                {site}, {listing_key}, {title}, {url}
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            """.format(
                normalized=sql(item["normalized"]),
                site=sql(item["site"]),
                listing_key=sql(item["listing_key"]),
                title=sql(item["title"]),
                url=sql(item["url"]),
            )
        )

        statements.append(
            """
            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = {listing_key}),
                {price}, {rating}, {source_file}
            );
            """.format(
                listing_key=sql(item["listing_key"]),
                price=item["price"],
                rating=(
                    str(item["rating"])
                    if item["rating"] is not None else "NULL"
                ),
                source_file=sql(item["source_file"]),
            )
        )

    for source_file in sorted({item["source_file"] for item in records}):
        count = sum(
            item["source_file"] == source_file for item in records
        )
        statements.append(
            "INSERT INTO collection_runs (source_file, rows_imported) "
            f"VALUES ({sql(source_file)}, {count});"
        )

    return "\n".join(statements)


def main():
    csv_files = [
        ROOT / "results_mobile.csv",
        ROOT / "results_wireless_mouse.csv",
    ]

    records = []
    for path in csv_files:
        if not path.exists():
            print(f"CSV not found: {path}")
            continue

        loaded = load_csv(path)
        print(f"Read {len(loaded)} valid rows from {path.name}")
        records.extend(loaded)

    if not records:
        raise SystemExit("No valid CSV records found. Nothing uploaded.")

    SQL_OUTPUT.parent.mkdir(parents=True, exist_ok=True)
    SQL_OUTPUT.write_text(build_sql(records), encoding="utf-8")

    print(f"\nPrepared {len(records)} price observations.")
    print("Uploading to Cloudflare D1...")

    command = (
        f'npx wrangler d1 execute "{DATABASE}" '
        f'--remote --file="{SQL_OUTPUT}"'
    )

    subprocess.run(
        ["cmd.exe", "/d", "/c", command],
        cwd=ROOT,
        check=True,
    )

    print("\nD1 upload command completed.")
    print(f"Processed {len(records)} observations.")


if __name__ == "__main__":
    main()
