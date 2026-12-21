"""Validate the scraper CSVs before importing them into D1.

This is a local preflight command. It does not modify CSV files or contact
Cloudflare; upload_to_d1.py performs normalization and ingestion.
"""
from pathlib import Path

from upload_to_d1 import DEFAULT_CSVS, ROOT, read_csv_records


def main() -> None:
    total = 0
    for filename in DEFAULT_CSVS:
        path = ROOT / filename
        if not path.is_file():
            print(f"Not found: {filename}")
            continue
        records = read_csv_records(path)
        total += len(records)
        print(f"{filename}: {len(records)} valid product rows")
    print(f"Total valid rows ready for import: {total}")


if __name__ == "__main__":
    main()
