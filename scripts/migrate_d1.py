"""Apply additive compatibility columns to the existing D1 database."""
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


def query(sql: str):
    response = SESSION.post(URL, json={"sql": sql, "params": []}, timeout=30)
    try:
        payload = response.json()
    except ValueError:
        raise RuntimeError(f"D1 returned non-JSON HTTP {response.status_code}: {response.text[:500]}")
    if response.status_code >= 400 or not payload.get("success"):
        raise RuntimeError(f"D1 migration failed (HTTP {response.status_code}): {payload.get('errors', payload)}")
    return (payload.get("result") or [{}])[0].get("results", [])


def ensure_columns(table: str, columns: dict[str, str]) -> None:
    existing = {row["name"] for row in query(f"PRAGMA table_info({table})")}
    for name, definition in columns.items():
        if name not in existing:
            query(f"ALTER TABLE {table} ADD COLUMN {name} {definition}")
            print(f"Added {table}.{name}")
        else:
            print(f"Verified {table}.{name}")


def main() -> int:
    ensure_columns("price_observations", {
        "availability": "TEXT",
        "discount_pct": "REAL",
    })
    ensure_columns("collection_runs", {
        "rows_read": "INTEGER NOT NULL DEFAULT 0",
        "rows_inserted": "INTEGER NOT NULL DEFAULT 0",
        "rows_rejected": "INTEGER NOT NULL DEFAULT 0",
    })
    print("D1 compatibility migration complete.")
    return 0


if __name__ == "__main__":
    try:
        sys.exit(main())
    except Exception as exc:
        print(f"ERROR: {exc}", file=sys.stderr)
        sys.exit(1)
