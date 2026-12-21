"""Permission-aware product catalogue crawler.

Only crawl sources that you are authorized to access. The crawler checks
robots.txt, uses conservative per-host delays, stays on configured domains,
and stops rather than bypassing login walls, CAPTCHAs, or bot protections.

Configure sources in catalog_sources.json using catalog_sources.example.json.
"""
from __future__ import annotations

import argparse
import csv
import json
import re
import time
import unicodedata
from collections import deque
from pathlib import Path
from urllib.parse import urljoin, urlparse, urldefrag
from urllib.robotparser import RobotFileParser

import requests
from bs4 import BeautifulSoup

ROOT = Path(__file__).resolve().parent
USER_AGENT = "PriceDiscountIntelligenceBot/1.0"
DEFAULT_CONFIG = ROOT / "catalog_sources.json"
DEFAULT_OUTPUT = ROOT / "results_catalog.csv"
BLOCK_MARKERS = (
    "captcha", "verify you are human", "access denied",
    "unusual traffic", "automated requests", "robot check",
)
PRODUCT_PATH = re.compile(r"/(product|products|item|items|p|dp)/", re.I)


def normalized(value: str) -> str:
    value = unicodedata.normalize("NFKC", value).casefold()
    return " ".join(re.sub(r"[^\w]+", " ", value).split())


def host_allowed(url: str, domains: list[str]) -> bool:
    host = (urlparse(url).hostname or "").lower().rstrip(".")
    return bool(host) and any(
        host == domain.lower().rstrip(".")
        or host.endswith("." + domain.lower().rstrip("."))
        for domain in domains
    )


def walk_json(value):
    if isinstance(value, dict):
        yield value
        for child in value.values():
            yield from walk_json(child)
    elif isinstance(value, list):
        for child in value:
            yield from walk_json(child)


def is_product_type(value) -> bool:
    types = value if isinstance(value, list) else [value]
    return any(str(item).split("/")[-1].casefold() == "product" for item in types)


def first_value(value):
    if isinstance(value, list):
        return first_value(value[0]) if value else ""
    if isinstance(value, dict):
        return value.get("name") or value.get("value") or ""
    return value or ""


def parse_products(html: str, page_url: str, source_name: str) -> list[dict]:
    soup = BeautifulSoup(html, "html.parser")
    results = []
    for script in soup.select('script[type="application/ld+json"]'):
        raw = script.string or script.get_text()
        try:
            payload = json.loads(raw)
        except (json.JSONDecodeError, TypeError):
            continue
        for node in walk_json(payload):
            if not is_product_type(node.get("@type")):
                continue
            title = str(first_value(node.get("name"))).strip()
            if not title:
                continue
            offers = node.get("offers") or {}
            if isinstance(offers, list):
                offers = offers[0] if offers else {}
            if not isinstance(offers, dict):
                offers = {}
            price = first_value(offers.get("price"))
            if not price:
                spec = offers.get("priceSpecification") or {}
                price = first_value(spec.get("price"))
            price_text = re.sub(r"[^0-9.]", "", str(price))
            try:
                price_number = float(price_text)
            except (TypeError, ValueError):
                continue
            if price_number <= 0:
                continue
            brand = first_value(node.get("brand"))
            rating_data = node.get("aggregateRating") or {}
            rating = first_value(rating_data.get("ratingValue")) if isinstance(rating_data, dict) else ""
            product_url = node.get("url") or page_url
            product_url = urljoin(page_url, str(product_url))
            results.append({
                "site": source_name,
                "title": title[:500],
                "price": str(price_number),
                "rating": str(rating),
                "url": product_url,
                "_brand": str(brand),
                "_gtin": str(node.get("gtin13") or node.get("gtin") or node.get("gtin12") or node.get("gtin8") or node.get("sku") or ""),
            })
    return results


class PoliteCrawler:
    def __init__(self, domains: list[str], delay: float):
        self.domains = domains
        self.delay = max(2.0, float(delay))
        self.session = requests.Session()
        self.session.headers.update({
            "User-Agent": USER_AGENT,
            "Accept": "text/html,application/xhtml+xml",
        })
        self.robots: dict[str, tuple[RobotFileParser, bool]] = {}
        self.last_request: dict[str, float] = {}

    def allowed(self, url: str) -> bool:
        if not host_allowed(url, self.domains):
            return False
        parsed = urlparse(url)
        if parsed.scheme != "https":
            print(f"Skipping non-HTTPS URL: {url}")
            return False
        origin = f"{parsed.scheme}://{parsed.netloc}"
        if origin not in self.robots:
            robots_url = origin + "/robots.txt"
            parser = RobotFileParser()
            try:
                response = self.session.get(robots_url, timeout=20)
                if 200 <= response.status_code < 300:
                    parser.parse(response.text.splitlines())
                    self.robots[origin] = (parser, True)
                elif 400 <= response.status_code < 500:
                    parser.parse([])
                    self.robots[origin] = (parser, True)
                else:
                    print(f"Cannot verify robots.txt for {origin}; skipping host.")
                    self.robots[origin] = (parser, False)
            except requests.RequestException as exc:
                print(f"Cannot read robots.txt for {origin}: {exc}; skipping host.")
                self.robots[origin] = (parser, False)
        parser, robots_ok = self.robots[origin]
        return robots_ok and parser.can_fetch(USER_AGENT, url)

    def fetch(self, url: str) -> str | None:
        if not self.allowed(url):
            print(f"Not permitted by source configuration/robots.txt: {url}")
            return None
        host = urlparse(url).netloc
        wait = self.delay - (time.monotonic() - self.last_request.get(host, 0))
        if wait > 0:
            time.sleep(wait)
        try:
            response = self.session.get(url, timeout=30, allow_redirects=False)
            self.last_request[host] = time.monotonic()
        except requests.RequestException as exc:
            print(f"Request failed for {url}: {exc}")
            return None
        if response.is_redirect:
            print(f"Redirect encountered; not following automatically: {url}")
            return None
        if response.status_code in (401, 403, 429):
            print(f"Access restricted (HTTP {response.status_code}); stopping this source.")
            return None
        if response.status_code != 200:
            print(f"HTTP {response.status_code}: {url}")
            return None
        content_type = response.headers.get("Content-Type", "").lower()
        if "html" not in content_type:
            print(f"Non-HTML response skipped: {url}")
            return None
        html = response.text
        if any(marker in html.casefold() for marker in BLOCK_MARKERS):
            print(f"Verification/access block detected; stopping this source: {url}")
            return None
        return html


def crawl_source(source: dict, target_remaining: int) -> list[dict]:
    name = str(source.get("name", "")).strip().lower()
    category = str(source.get("category", "")).strip()
    domains = source.get("allowed_domains") or []
    starts = source.get("start_urls") or []
    if not re.fullmatch(r"[a-z0-9][a-z0-9_-]{0,49}", name):
        print("Skipping source with invalid name.")
        return []
    if source.get("permission_confirmed") is not True:
        print(f"[{name}] Set permission_confirmed=true only after confirming authorization.")
        return []
    if not domains or not starts:
        print(f"[{name}] No allowed_domains/start_urls configured; skipping.")
        return []
    delay = source.get("delay_seconds", 4)
    crawler = PoliteCrawler(domains, delay)
    max_pages = max(1, int(source.get("max_pages", 500)))
    queue = deque(starts)
    queued = set(starts)
    visited = set()
    output = []
    product_keys = set()

    while queue and len(visited) < max_pages and len(product_keys) < target_remaining:
        url = urldefrag(queue.popleft())[0]
        if url in visited or not host_allowed(url, domains):
            continue
        visited.add(url)
        html = crawler.fetch(url)
        if not html:
            continue
        for item in parse_products(html, url, name):
            identity = item["_gtin"] or normalized(item["_brand"] + " " + item["title"])
            identity = identity or normalized(item["url"])
            product_keys.add(identity)
            item["category"] = category
            output.append(item)
        soup = BeautifulSoup(html, "html.parser")
        for anchor in soup.select("a[href]"):
            href = urljoin(url, anchor.get("href", ""))
            href = urldefrag(href)[0]
            if href in queued or href in visited or not host_allowed(href, domains):
                continue
            # Follow product pages and explicit pagination only; avoid crawling
            # arbitrary navigation, account, search, or checkout links.
            rel = anchor.get("rel") or []
            is_next = "next" in [str(x).lower() for x in rel]
            if PRODUCT_PATH.search(urlparse(href).path) or is_next:
                queue.append(href)
                queued.add(href)
    print(f"[{name}] visited {len(visited)} pages; extracted {len(product_keys)} unique product identities.")
    return output


def main():
    parser = argparse.ArgumentParser(description="Collect products from explicitly authorized catalogues.")
    parser.add_argument("--config", type=Path, default=DEFAULT_CONFIG)
    parser.add_argument("--output", type=Path, default=DEFAULT_OUTPUT)
    parser.add_argument("--target", type=int, default=5000)
    args = parser.parse_args()
    if args.target < 1:
        parser.error("--target must be positive")
    if not args.config.is_file():
        raise SystemExit(
            f"Missing {args.config}. Copy catalog_sources.example.json to "
            "catalog_sources.json and add sources you are authorized to crawl."
        )
    config = json.loads(args.config.read_text(encoding="utf-8"))
    sources = config.get("sources", [])
    all_rows = []
    global_products = set()
    for source in sources:
        rows = crawl_source(source, max(0, args.target - len(global_products)))
        for row in rows:
            identity = row["_gtin"] or normalized(row["_brand"] + " " + row["title"])
            if not identity:
                identity = normalized(row["url"])
            global_products.add(identity)
            all_rows.append({k: row[k] for k in ("site", "title", "price", "rating", "url")})
        print(f"Progress: {len(global_products)} / {args.target} unique products")
        if len(global_products) >= args.target:
            break
    args.output.parent.mkdir(parents=True, exist_ok=True)
    with args.output.open("w", newline="", encoding="utf-8-sig") as handle:
        writer = csv.DictWriter(handle, fieldnames=["site", "title", "price", "rating", "url"])
        writer.writeheader()
        writer.writerows(all_rows)
    print(f"Saved {len(all_rows)} marketplace rows covering {len(global_products)} unique product identities to {args.output}")
    if len(global_products) < args.target:
        print("Target not reached. Add more authorized sources/category URLs or increase each source's max_pages.")


if __name__ == "__main__":
    main()
