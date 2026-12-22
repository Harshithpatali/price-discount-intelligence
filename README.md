# Price & Discount Intelligence Tracker

A permission-aware product catalogue and price-observation pipeline that collects
structured product data from explicitly authorized public catalogues and stores
it in Cloudflare D1.

**Collection is not enabled for a website merely because its pages are public.**
Before configuring a source, review its current terms, robots.txt, licence and
your authorization for automated access and reuse. Do not bypass logins,
CAPTCHAs, access controls, rate limits or bot protections.

## Current collection policy

- Amazon.in and Flipkart direct HTML scraping adapters have been retired.
  Their published terms restrict automated page scraping/monitoring through
  methods not purposely made available. Add them only if you obtain a permitted
  interface or written authorization that covers your use.
- The generic crawler accepts only configured HTTPS domains and category URLs.
- A source must have `permission_confirmed: true`; this is an operator attestation,
  not a legal determination by this software.
- The crawler checks robots.txt, applies a minimum 2-second per-host delay,
  stays within the domain allowlist, and stops on access-denied/verification
  responses. It does not rotate proxies, solve CAPTCHAs, or evade restrictions.
- Product extraction uses Schema.org JSON-LD Product/Offer fields. Pages without
  a structured product name and numeric offer price are not imported.

## 1. Install

Windows PowerShell:

```powershell
cd D:\product_scraper
python -m pip install -r requirements.txt
```

## 2. Configure authorized catalogue sources

Copy the example:

```powershell
Copy-Item catalog_sources.example.json catalog_sources.json
notepad catalog_sources.json
```

For each source, fill in:
- `name`: short lowercase identifier (becomes the marketplace/source value);
- `category`: one of your product categories;
- `permission_confirmed`: set true only after you have confirmed the source
  permits your intended automated access and reuse;
- `allowed_domains`: exact domains the crawler may visit;
- `start_urls`: category/listing pages you are authorized to crawl;
- `max_pages`: per-source page ceiling;
- `delay_seconds`: requested delay (the crawler enforces at least 2 seconds).

The example deliberately contains no live website URLs. Do not guess category
URLs or treat a robots.txt allowance as permission overriding website terms.

Ten initial category targets:
1. Mobiles
2. Laptops
3. Headphones and audio
4. Computer accessories
5. Home appliances
6. Fashion
7. Grocery and FMCG
8. TVs and entertainment
9. Cameras and accessories
10. Personal care

## 3. Collect up to 5,000 unique products

```powershell
python catalog_scraper.py --target 5000
```

Optional custom config/output:

```powershell
python catalog_scraper.py --config catalog_sources.json --output results_catalog.csv --target 5000
```

The crawler follows product-detail links and explicit next-page links on the
configured domains. It uses GTIN/SKU when available, otherwise normalized
brand + product title, to estimate unique product identities. A source may
yield fewer products than expected; the script reports actual coverage and
never fabricates rows to reach the target.

The output is compatible with the D1 uploader:
`site,title,price,rating,url`. Each row represents a source listing; one product
may have more than one listing if it appears at multiple authorized sources.

## 4. Validate and upload to Cloudflare D1

First run a dry run:

```powershell
python upload_to_d1.py --csv results_catalog.csv --dry-run
```

Then upload:

```powershell
python upload_to_d1.py --csv results_catalog.csv
```

Wrangler uses your local `npx wrangler login` session. No API token should be
committed to the repository.

## 5. Verify the tracker tables

```powershell
npx wrangler d1 execute DB --remote --command "SELECT COUNT(*) AS unique_products FROM tracker_products;"
npx wrangler d1 execute DB --remote --command "SELECT marketplace, COUNT(*) AS listings FROM tracker_marketplace_listings GROUP BY marketplace;"
npx wrangler d1 execute DB --remote --command "SELECT COUNT(*) AS observations FROM tracker_price_observations;"
```


## 7. Run collection automatically with GitHub Actions

The scheduled workflow is `.github/workflows/catalogue-collection.yml`. It runs
daily at 09:00 India Standard Time (03:30 UTC) and can also be started manually
from the Actions tab.

Before enabling it, add these repository Actions secrets under
**Settings → Secrets and variables → Actions → New repository secret**:

- `CATALOG_SOURCES_JSON`: the complete JSON contents of your private
  `catalog_sources.json`. Set `permission_confirmed: true` only for sources
  you have independently verified you are authorized to crawl.
- `CLOUDFLARE_API_TOKEN`: a Cloudflare API token with permission to write to
  the target D1 database.
- `CLOUDFLARE_ACCOUNT_ID`: your Cloudflare account ID.

The D1 database ID and binding are already declared in `wrangler.toml`.
Never commit the private source configuration or Cloudflare token.

To start a run manually:
1. Open the repository on GitHub.
2. Select **Actions → Scheduled product catalogue collection**.
3. Select **Run workflow**, choose the target (default 5000), and confirm.
4. Open the run to inspect logs. Download the CSV/SQL artifact if needed.

The workflow writes the private source JSON only on the temporary GitHub runner,
collects the configured sources, validates the CSV, uploads it to D1, and saves
a 14-day run artifact. It does not push collected product data back to Git.

Scheduled runs are best-effort: GitHub may delay cron starts during high load.
The workflow cannot collect from a source that blocks automation or whose terms
do not permit the configured use. A 5,000 target is a target, not a guarantee;
the run reports actual unique product coverage.

## 8. Tests

```powershell
python -m pytest -q
python -m compileall -q catalog_scraper.py scraper.py parsers.py upload_to_d1.py prepare_scraped_csv.py
```

Tests use local HTML fixtures and do not contact any website or Cloudflare.

## Data quality and interpretation

- A scraped offer price is a point-in-time observation, not a guarantee of
  current checkout price, shipping cost, stock, or seller eligibility.
- Rating is optional and source-dependent.
- Historical price trends become meaningful only after repeated, comparable
  observations for the same listing.
- Product deduplication by GTIN/SKU is stronger than title matching; title
  matching can merge distinct variants or split renamed products and should be
  reviewed before publishing analytics.
