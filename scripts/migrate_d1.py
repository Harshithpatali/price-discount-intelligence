"""Create isolated, forward-compatible tables for the price tracker in D1."""
import os
import sys

import requests

ACCOUNT_ID = os.environ["CLOUDFLARE_ACCOUNT_ID"]
DATABASE_ID = os.environ["D1_DATABASE_ID"]
API_TOKEN = os.environ["CLOUDFLARE_API_TOKEN"]
URL = (
    "https://api.cloudflare.com/client/v4/accounts/"
    f"{ACCOUNT_ID}/d1/database/{DATABASE_ID}/query"
)
SESSION = requests.Session()
SESSION.headers.update({
    "Authorization": f"Bearer {API_TOKEN}",
    "Content-Type": "application/json",
})

MIGRATION = [
    """CREATE TABLE IF NOT EXISTS tracker_products (
        id TEXT PRIMARY KEY,
        title TEXT NOT NULL,
        brand TEXT,
        category TEXT,
        created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
        updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
    )""",
    """CREATE TABLE IF NOT EXISTS tracker_marketplace_listings (
        id TEXT PRIMARY KEY,
        product_id TEXT NOT NULL REFERENCES tracker_products(id),
        marketplace TEXT NOT NULL,
        external_id TEXT NOT NULL,
        product_url TEXT,
        created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
        UNIQUE(marketplace, external_id)
    )""",
    """CREATE TABLE IF NOT EXISTS tracker_price_observations (
        id TEXT PRIMARY KEY,
        listing_id TEXT NOT NULL REFERENCES tracker_marketplace_listings(id),
        observed_at TEXT NOT NULL,
        current_price REAL NOT NULL CHECK(current_price > 0),
        mrp REAL CHECK(mrp IS NULL OR mrp > 0),
        currency TEXT NOT NULL DEFAULT 'INR',
        availability TEXT,
        discount_pct REAL,
        created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
        UNIQUE(listing_id, observed_at, current_price, mrp)
    )""",
    """CREATE TABLE IF NOT EXISTS tracker_collection_runs (
        id TEXT PRIMARY KEY,
        source TEXT NOT NULL,
        status TEXT NOT NULL CHECK(status IN ('running','success','partial','failed')),
        started_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
        finished_at TEXT,
        rows_read INTEGER NOT NULL DEFAULT 0,
        rows_inserted INTEGER NOT NULL DEFAULT 0,
        rows_rejected INTEGER NOT NULL DEFAULT 0,
        error_message TEXT
    )""",
    "CREATE INDEX IF NOT EXISTS idx_tracker_listings_product ON tracker_marketplace_listings(product_id)",
    "CREATE INDEX IF NOT EXISTS idx_tracker_observations_listing_time ON tracker_price_observations(listing_id, observed_at DESC)",
    "CREATE INDEX IF NOT EXISTS idx_tracker_runs_started ON tracker_collection_runs(started_at DESC)",
]


def query(sql: str):
    response = SESSION.post(URL, json={"sql": sql, "params": []}, timeout=30)
    try:
        payload = response.json()
    except ValueError:
        raise RuntimeError(f"D1 returned non-JSON HTTP {response.status_code}: {response.text[:500]}")
    if response.status_code >= 400 or not payload.get("success"):
        raise RuntimeError(f"D1 migration failed (HTTP {response.status_code}): {payload.get('errors', payload)}")
    return (payload.get("result") or [{}])[0].get("results", [])


def main() -> int:
    for statement in MIGRATION:
        query(statement)
    print("Isolated price-tracker D1 schema is ready.")
    return 0


if __name__ == "__main__":
    try:
        sys.exit(main())
    except Exception as exc:
        print(f"ERROR: {exc}", file=sys.stderr)
        sys.exit(1)
