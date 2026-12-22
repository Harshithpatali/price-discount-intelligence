"""Validate one or more scraper CSVs before importing them into D1."""
from __future__ import annotations

import argparse
from pathlib import Path

from upload_to_d1 import DEFAULT_CSVS, ROOT, read_csv_records


def main() -> None:
    parser = argparse.ArgumentParser(description="Validate scraped product CSV files.")
    parser.add_argument(
        "--csv", action="append", dest="csv_files",
        help="CSV path (repeat this option to validate multiple files).",
    )
    args = parser.parse_args()
    filenames = args.csv_files or list(DEFAULT_CSVS)
    total = 0
    for filename in filenames:
        candidate = Path(filename)
        path = candidate if candidate.is_absolute() else ROOT / candidate
        if not path.is_file():
            raise SystemExit(f"CSV not found: {path}")
        records = read_csv_records(path)
        total += len(records)
        print(f"{path.name}: {len(records)} valid product rows")
        if not records:
            raise SystemExit(f"No valid product rows found in {path.name}")
    print(f"Total valid rows ready for import: {total}")


if __name__ == "__main__":
    main()
