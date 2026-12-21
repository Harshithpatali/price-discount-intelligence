"""
Product search scraper for Amazon.in and Flipkart (personal, low-volume use).

  python scraper.py "wireless mouse"                  # plain HTTP (easily blocked)
  python scraper.py "wireless mouse" --mode browser   # opens your installed Chrome

In browser mode, if a site shows a verification page, solve it yourself in the
window and press Enter. The script never tries to solve or evade it.
"""
from __future__ import annotations

import argparse
import csv
import random
import re
import time
from pathlib import Path
from urllib.parse import quote_plus

from parsers import is_blocked, parse_amazon, parse_flipkart

RAW_DIR = Path("raw_html")
RAW_DIR.mkdir(exist_ok=True)

SITES = {
    "amazon": ("https://www.amazon.in/s?k={q}", parse_amazon),
    "flipkart": ("https://www.flipkart.com/search?q={q}", parse_flipkart),
}
HEADERS = {
    "User-Agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 "
                  "(KHTML, like Gecko) Chrome/124.0 Safari/537.36",
    "Accept-Language": "en-IN,en;q=0.9",
}


def polite_sleep():
    time.sleep(random.uniform(4, 8))


def save_raw(name: str, html: str):
    (RAW_DIR / f"{name}.html").write_text(html, encoding="utf-8")


def fetch_requests(url: str, name: str) -> str | None:
    import requests
    polite_sleep()
    r = requests.get(url, headers=HEADERS, timeout=20)
    save_raw(name, r.text)
    if r.status_code != 200:
        print(f"[{name}] HTTP {r.status_code}")
        return None
    return r.text


def make_browser_fetcher():
    from playwright.sync_api import sync_playwright
    pw = sync_playwright().start()
    try:
        # Use the Google Chrome already installed on this computer
        ctx = pw.chromium.launch_persistent_context(
            "browser_profile", channel="chrome", headless=False)
    except Exception:
        print("Installed Chrome not found, falling back to Playwright's Chromium "
              "(run: playwright install chromium)")
        ctx = pw.chromium.launch_persistent_context("browser_profile", headless=False)
    page = ctx.pages[0] if ctx.pages else ctx.new_page()

    def fetch(url: str, name: str) -> str | None:
        from playwright.sync_api import Error as PWError, TimeoutError as PWTimeout
        polite_sleep()
        try:
            # "commit" returns as soon as the server responds; we wait for content ourselves
            page.goto(url, wait_until="commit", timeout=90000)
        except PWTimeout:
            print(f"[{name}] No response after 90s (slow network, or the site is stalling). Skipping.")
            return None
        except PWError as e:
            print(f"[{name}] Navigation error: {str(e).splitlines()[0]}")
            return None
        try:
            page.wait_for_load_state("domcontentloaded", timeout=45000)
        except PWTimeout:
            print(f"[{name}] Page is slow to load; using whatever has loaded so far.")
        page.wait_for_timeout(3000)
        html = page.content()
        if is_blocked(html):
            input(f"[{name}] A verification page is showing. Solve it in the browser "
                  f"window yourself, then press Enter here... ")
            page.wait_for_timeout(1500)
            html = page.content()
        save_raw(name, html)
        return html

    def close():
        ctx.close()
        pw.stop()

    return fetch, close


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("query")
    ap.add_argument("--mode", choices=["requests", "browser"], default="requests")
    ap.add_argument("--sites", nargs="+", choices=list(SITES), default=list(SITES))
    args = ap.parse_args()

    close = lambda: None
    if args.mode == "browser":
        fetch, close = make_browser_fetcher()
    else:
        fetch = fetch_requests

    q, slug, rows = quote_plus(args.query), re.sub(r"\W+", "_", args.query), []
    try:
        for site in args.sites:
            url_tpl, parser = SITES[site]
            name = f"{site}_{slug}"
            html = fetch(url_tpl.format(q=q), name)
            if not html:
                continue
            if is_blocked(html):
                print(f"[{name}] Blocked (verification page). Try --mode browser, "
                      f"wait a while, or use the official affiliate APIs.")
                continue
            found = parser(html)
            print(f"[{name}] parsed {len(found)} products")
            if not found:
                print(f"    0 results: open raw_html/{name}.html to see what was returned.")
            rows += found
    finally:
        close()

    out = f"results_{slug}.csv"
    with open(out, "w", newline="", encoding="utf-8-sig") as f:
        w = csv.DictWriter(f, fieldnames=["site", "title", "price", "rating", "url"])
        w.writeheader()
        w.writerows(rows)
    print(f"Saved {len(rows)} rows to {out}")


if __name__ == "__main__":
    main()