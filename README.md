# Product scraper (Amazon.in + Flipkart)

For small, personal, low-volume use. Both sites' terms restrict automated access,
so keep requests few and slow. For anything ongoing, prefer the official affiliate APIs.

## Setup
    pip install -r requirements.txt
    # --mode browser uses your installed Google Chrome. Only if you don't have Chrome:
    # playwright install chromium

## Run
    python scraper.py "wireless mouse"                 # plain HTTP
    python scraper.py "wireless mouse" --mode browser  # opens your Chrome
    python scraper.py "wireless mouse" --sites amazon  # one site only

Output: `results_<query>.csv` (opens fine in Excel) and raw pages in `raw_html/`.

## If you hit a verification page
- Plain mode just reports "Blocked" and skips that site.
- Browser mode pauses so you can complete the check yourself, then continues.
- Still blocked? Wait, reduce how often you run it, or use the affiliate APIs / a Kaggle dataset.

## If you get 0 results
Open the matching file in `raw_html/`. If it's a real product page, the selectors in
`parsers.py` need updating (sites change markup often). Send me the file's relevant section and I'll fix it.

## Tests
    pytest -q
Tests run against small hand-made sample pages, so they verify parsing logic, not live site markup.
