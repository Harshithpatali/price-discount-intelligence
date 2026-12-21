"""CSV validation and append-only price observation pipeline."""
from __future__ import annotations

from datetime import datetime, timezone
import math
from pathlib import Path
from typing import Any

import pandas as pd

REQUIRED_COLUMNS = {"marketplace", "external_id", "title", "current_price"}


def _clean_text(value: Any) -> str | None:
    if pd.isna(value):
        return None
    text = str(value).strip()
    return text or None


def normalize_frame(frame: pd.DataFrame) -> tuple[pd.DataFrame, int]:
    missing = REQUIRED_COLUMNS - set(frame.columns)
    if missing:
        raise ValueError(f"CSV is missing required columns: {', '.join(sorted(missing))}")

    data = frame.copy()
    for column in ("marketplace", "external_id", "title"):
        data[column] = data[column].map(_clean_text)
    data["current_price"] = pd.to_numeric(data["current_price"], errors="coerce")
    if "mrp" not in data:
        data["mrp"] = None
    data["mrp"] = pd.to_numeric(data["mrp"], errors="coerce")
    data.loc[~data["mrp"].map(lambda value: pd.isna(value) or math.isfinite(float(value))), "mrp"] = None
    if "currency" not in data:
        data["currency"] = "INR"
    data["currency"] = data["currency"].fillna("INR").astype(str).str.upper().str.strip()
    if "observed_at" not in data:
        data["observed_at"] = datetime.now(timezone.utc).isoformat()
    data["observed_at"] = pd.to_datetime(data["observed_at"], utc=True, errors="coerce")
    if "availability" not in data:
        data["availability"] = None
    if "brand" not in data:
        data["brand"] = None
    if "category" not in data:
        data["category"] = None
    if "product_url" not in data:
        data["product_url"] = None
    for column in ("availability", "brand", "category", "product_url"):
        data[column] = data[column].map(_clean_text)

    valid = (
        data["marketplace"].notna()
        & data["external_id"].notna()
        & data["title"].notna()
        & data["current_price"].notna()
        & data["current_price"].map(lambda value: math.isfinite(float(value)))
        & (data["current_price"] > 0)
        & data["observed_at"].notna()
        & data["currency"].ne("")
    )
    rejected = int((~valid).sum())
    data = data.loc[valid].copy()
    data["observed_at"] = data["observed_at"].map(lambda x: x.isoformat().replace("+00:00", "Z"))
    data["discount_pct"] = None
    has_mrp = data["mrp"].notna() & (data["mrp"] > 0)
    data.loc[has_mrp, "discount_pct"] = (
        (data.loc[has_mrp, "mrp"] - data.loc[has_mrp, "current_price"])
        / data.loc[has_mrp, "mrp"] * 100
    ).round(2)
    return data, rejected


def collect_csv(csv_path: str | Path, d1: Any, parquet_dir: str | Path) -> dict[str, int | str]:
    source = Path(csv_path)
    frame = pd.read_csv(source)
    normalized, rejected = normalize_frame(frame)
    run_rows = d1.query(
        "INSERT INTO tracker_collection_runs (id, source, status, rows_read, rows_rejected) "
        "VALUES (lower(hex(randomblob(16))), ?, 'running', ?, ?) RETURNING id",
        [source.name, len(frame), rejected],
    )
    run_id = run_rows[0]["id"]
    inserted = 0
    errors: list[str] = []

    for row in normalized.to_dict(orient="records"):
        try:
            product = d1.query(
                "SELECT id FROM tracker_products WHERE title = ? AND IFNULL(brand, '') = IFNULL(?, '') LIMIT 1",
                [row["title"], row.get("brand")],
            )
            if product:
                product_id = product[0]["id"]
            else:
                created = d1.query(
                    "INSERT INTO tracker_products (id, title, brand, category) "
                    "VALUES (lower(hex(randomblob(16))), ?, ?, ?) RETURNING id",
                    [row["title"], row.get("brand"), row.get("category") or "Uncategorized"],
                )
                product_id = created[0]["id"]

            listing = d1.query(
                "SELECT id FROM tracker_marketplace_listings WHERE marketplace = ? AND external_id = ? LIMIT 1",
                [row["marketplace"], row["external_id"]],
            )
            if listing:
                listing_id = listing[0]["id"]
            else:
                created = d1.query(
                    "INSERT INTO tracker_marketplace_listings "
                    "(id, product_id, marketplace, external_id, product_url) "
                    "VALUES (lower(hex(randomblob(16))), ?, ?, ?, ?) RETURNING id",
                    [product_id, row["marketplace"], row["external_id"], row.get("product_url")],
                )
                listing_id = created[0]["id"]

            result = d1.query(
                "INSERT OR IGNORE INTO tracker_price_observations "
                "(id, listing_id, observed_at, current_price, mrp, currency, availability, discount_pct) "
                "VALUES (lower(hex(randomblob(16))), ?, ?, ?, ?, ?, ?, ?) RETURNING id",
                [
                    listing_id, row["observed_at"], float(row["current_price"]),
                    None if pd.isna(row["mrp"]) else float(row["mrp"]),
                    row["currency"], row.get("availability"),
                    None if pd.isna(row["discount_pct"]) else float(row["discount_pct"]),
                ],
            )
            inserted += int(bool(result))
        except Exception as exc:  # keep other independent rows moving
            errors.append(f"{row.get('external_id')}: {exc}")

    output_dir = Path(parquet_dir)
    output_dir.mkdir(parents=True, exist_ok=True)
    output_file = output_dir / f"observations_{run_id}.parquet"
    normalized.to_parquet(output_file, index=False)

    status = "failed" if errors and inserted == 0 else "partial" if errors or rejected else "success"
    error_message = "; ".join(errors[:10]) if errors else None
    d1.query(
        "UPDATE tracker_collection_runs SET status = ?, finished_at = strftime('%Y-%m-%dT%H:%M:%fZ','now'), "
        "rows_inserted = ?, error_message = ? WHERE id = ?",
        [status, inserted, error_message, run_id],
    )
    return {
        "run_id": str(run_id), "status": status, "rows_read": len(frame),
        "rows_inserted": inserted, "rows_rejected": rejected,
    }
