# Price & Discount Intelligence Tracker — Local CSV to Cloudflare D1

This repository collects small, manually initiated product-search snapshots and
imports the resulting CSV files into your existing Cloudflare D1 database.
Use official affiliate APIs for ongoing or higher-volume collection. Do not
bypass CAPTCHAs, access controls, or site bot protections.

## 1. Install

Windows PowerShell:

```powershell
cd D:\product_scraper
python -m pip install -r requirements.txt
npm --version
npx wrangler --version
```

## 2. Authenticate Wrangler locally

```powershell
npx wrangler login
npx wrangler whoami
```

The repository's `wrangler.toml` maps the local binding `DB` to the existing
Cloudflare D1 database. Do not create a second database and do not put API
tokens in source code.

Test the remote connection:

```powershell
npx wrangler d1 execute DB --remote --command "SELECT 1 AS connection_test;"
```

## 3. Create the database schema (first run only)

```powershell
npx wrangler d1 execute DB --remote --file=cloudflare/schema.sql
```

The schema command uses `CREATE TABLE IF NOT EXISTS`, so it can safely be run
again. It creates products, marketplace listings, price observations,
collection runs, and CSV import-deduplication tables.

## 4. Collect CSV files locally

Run the scraper manually. Browser mode opens your local Chrome; if a site
requires verification, complete it yourself. Do not automate or evade checks.

```powershell
python scraper.py "mobile" --mode browser
python scraper.py "wireless mouse" --mode browser
```

The generated files are `results_mobile.csv` and
`results_wireless_mouse.csv`. They are ignored by Git and stay on your PC.

## 5. Validate and upload

Optional local preflight:

```powershell
python prepare_scraped_csv.py
```

Generate SQL without uploading:

```powershell
python upload_to_d1.py --dry-run
```

Upload both default CSVs:

```powershell
python upload_to_d1.py
```

Or specify files:

```powershell
python upload_to_d1.py --csv results_mobile.csv --csv results_wireless_mouse.csv
```

The uploader:
- repairs unquoted commas in product titles when the final price/rating/URL
  columns are still present;
- converts INR strings (for example, `₹1,299`) to numeric rupee values;
- parses ratings such as `4.2 out of 5 stars`;
- upserts products and marketplace listings;
- records price observations in D1;
- uses a SHA-256 fingerprint of each CSV plus listing key to avoid inserting
  the same CSV snapshot twice.

If you collect a new snapshot, the CSV content changes and it can create new
historical observations even when a product's price has not changed. If a
file's bytes are identical to an already imported file, it is skipped.

Wrangler uses the local `wrangler login` session. GitHub Actions secrets are
not automatically available to a local PowerShell process and are not needed
for this workflow.

## 6. Verify records in Cloudflare D1

Table counts:

```powershell
npx wrangler d1 execute DB --remote --command "SELECT 'products' AS table_name, COUNT(*) AS total FROM products UNION ALL SELECT 'marketplace_listings', COUNT(*) FROM marketplace_listings UNION ALL SELECT 'price_observations', COUNT(*) FROM price_observations UNION ALL SELECT 'collection_runs', COUNT(*) FROM collection_runs;"
```

Latest observations:

```powershell
npx wrangler d1 execute DB --remote --command "SELECT p.normalized_title, l.marketplace, l.title, o.price, o.rating, o.observed_at FROM price_observations o JOIN marketplace_listings l ON o.listing_id=l.listing_id JOIN products p ON l.product_id=p.product_id ORDER BY o.observed_at DESC LIMIT 25;"
```

## Tests

```powershell
python -m pytest -q
python -m compileall -q scraper.py parsers.py upload_to_d1.py prepare_scraped_csv.py
```

The tests use local fixture CSV/HTML and do not contact Amazon, Flipkart, or
Cloudflare.
