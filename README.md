# Price & Discount Intelligence Tracker

A Python data pipeline for ingesting product listings, recording price history, calculating discounts, and persisting observations in Cloudflare D1. The initial collector is CSV-first; marketplace adapters are intentionally gated on approved data feeds rather than storefront scraping.

## Current scope

- CSV ingestion with validation and normalized product/listing fields.
- Cloudflare D1 storage for products, marketplace listings, price observations, and collection runs.
- Append-only price history with duplicate-observation protection.
- Local Parquet export for downstream analytics.
- GitHub Actions manual workflow for a controlled sample run.
- Unit tests using a mocked D1 client; no live credentials are needed for the test suite.

> **Data notice:** `data/sample_products.csv` contains synthetic demonstration rows. It is not a live price feed and must not be represented as current marketplace pricing.

## Architecture

```text
CSV feed
  |
  v
CSV provider -> normalize + validate -> collection pipeline
                                      |             |
                                      v             v
                                  Cloudflare D1   local Parquet
                                      |
                                      v
                           analytics / dashboard (future)
```

## Repository layout

- `src/price_tracker/config.py` — environment configuration.
- `src/price_tracker/d1.py` — Cloudflare D1 REST client.
- `src/price_tracker/pipeline.py` — ingestion, validation, deduplication, and persistence.
- `cloudflare/migrations/0001_initial_schema.sql` — database schema.
- `data/sample_products.csv` — synthetic sample input.
- `.github/workflows/daily-collection.yml` — manually triggered collection workflow.
- `tests/` — isolated unit tests.

## Database schema

| Table | Purpose |
|---|---|
| `products` | Canonical product identity and descriptive attributes |
| `marketplace_listings` | Marketplace-specific listing identifiers and URLs |
| `price_observations` | Time-stamped current price, MRP, availability, and discount |
| `collection_runs` | Run-level status, counts, and error summary |

Price observations are historical records. A repeated observation with the same listing, timestamp, and price values is ignored. Product matching is listing-based in this first version; cross-marketplace fuzzy entity resolution is not enabled.

## Setup

Python 3.11+ is recommended.

```bash
python -m venv .venv
# Windows: .venv\Scripts\activate
# macOS/Linux: source .venv/bin/activate
pip install -e ".[dev]"
cp .env.example .env
```

Set these environment variables locally (never commit `.env`):

- `CLOUDFLARE_API_TOKEN` — Cloudflare API token with Account / D1 / Edit permission.
- `CLOUDFLARE_ACCOUNT_ID` — Cloudflare account ID.
- `D1_DATABASE_ID` — target D1 database UUID.
- `PARQUET_DIR` — optional local Parquet output directory (defaults to `data/parquet`).

The workflow applies an idempotent compatibility migration that creates isolated `tracker_*` tables. This avoids colliding with any older tables already present in the selected D1 database. For manual setup, the same migration runs automatically in GitHub Actions before collection. The original baseline SQL remains available for reference:

```bash
npx wrangler d1 execute price-discount-intelligence --remote --file=cloudflare/migrations/0001_initial_schema.sql
```

Confirm the Wrangler database binding/name points to the dedicated `price-discount-intelligence` database. Do not run this migration against unrelated databases.

## Run ingestion

```bash
price-tracker collect --csv data/sample_products.csv
```

For a real feed, provide a CSV with these columns:

| Column | Required | Description |
|---|---:|---|
| `marketplace` | yes | Marketplace/source label |
| `external_id` | yes | Stable listing ID from the source |
| `title` | yes | Product/listing title |
| `current_price` | yes | Observed selling price |
| `currency` | no | ISO currency code; defaults to INR |
| `mrp` | no | Reference/list price |
| `product_url` | no | Canonical listing URL |
| `brand`, `category` | no | Product metadata |
| `availability` | no | Availability label |
| `observed_at` | no | ISO-8601 timestamp; defaults to current UTC time |

Invalid rows are reported and excluded. The pipeline records run counts and marks a run `success`, `partial`, or `failed`.

## GitHub Actions

The workflow is manual-only (`workflow_dispatch`). Add these repository Actions secrets:

- `CLOUDFLARE_API_TOKEN`
- `CLOUDFLARE_ACCOUNT_ID`
- `D1_DATABASE_ID`

The workflow uploads generated Parquet files as a short-lived Actions artifact. It does **not** persist Parquet to Hugging Face or any external object store. Scheduled collection is intentionally not enabled until a compliant, authenticated data source and its operating terms are configured.

## Marketplace data policy

This repository does not scrape Amazon, Flipkart, or other storefront pages. The CSV provider is ready. A future adapter should consume an official affiliate/API/export feed only where the user has the required approval and credentials. Amazon API access is not configured. Flipkart feed ingestion requires an approved feed URL and an explicit field mapping. No live marketplace collection is claimed by this starter.

## Quality checks

```bash
pytest
python -m compileall -q src tests
```

Tests mock D1 calls and Parquet writing. They validate application logic, not the availability of the Cloudflare account, live D1 schema, or a real Parquet engine. Install project dependencies to exercise actual Parquet output.

## Known limitations / roadmap

1. Add official marketplace feed adapters after access is approved.
2. Add product entity resolution across marketplace listings.
3. Add data-quality monitoring and price anomaly detection.
4. Add dashboard/API serving and analytics metrics.
5. Add durable Parquet object storage (e.g. Hugging Face or S3) after credentials and retention policy are configured.
6. Add scheduled runs only after a reliable source and alerting are available.

## License

No license is specified yet. Add a license before granting reuse rights.
