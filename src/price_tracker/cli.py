"""Command-line interface."""
import argparse

from dotenv import load_dotenv

from price_tracker.config import Settings
from price_tracker.d1 import D1Client
from price_tracker.pipeline import collect_csv


def main() -> None:
    load_dotenv()
    parser = argparse.ArgumentParser(description="Ingest product prices from a CSV file.")
    subparsers = parser.add_subparsers(dest="command", required=True)
    collect = subparsers.add_parser("collect", help="Collect CSV rows into Cloudflare D1")
    collect.add_argument("--csv", required=True, help="Input CSV path")
    args = parser.parse_args()

    if args.command == "collect":
        settings = Settings.from_env()
        client = D1Client(settings.account_id, settings.database_id, settings.api_token)
        result = collect_csv(args.csv, client, settings.parquet_dir)
        print(result)
        if result["status"] == "failed":
            raise SystemExit(1)


if __name__ == "__main__":
    main()
