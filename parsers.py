"""HTML parsing + block-page detection. Pure functions, no network."""
from __future__ import annotations

import re
from urllib.parse import urljoin

from bs4 import BeautifulSoup

# Phrases that appear on real verification pages (not just any mention of "captcha").
BLOCK_PHRASES = [
    "type the characters you see in this image",
    "enter the characters you see below",
    "/errors/validatecaptcha",
    "sorry, we just need to make sure you're not a robot",
    "to discuss automated access to amazon data",
    "are you a human",
    "access denied",
    "unusual traffic",
    "verify you are human",
]


def is_blocked(html: str) -> bool:
    low = html.lower()
    return any(p in low for p in BLOCK_PHRASES)


def parse_amazon(html: str) -> list[dict]:
    soup = BeautifulSoup(html, "html.parser")
    rows = []
    for card in soup.select('div[data-component-type="s-search-result"]'):
        title = card.select_one("h2")
        if not title:
            continue
        price = card.select_one("span.a-price > span.a-offscreen")
        rating = card.select_one("span.a-icon-alt")
        link = card.select_one("h2 a") or card.select_one("a.a-link-normal[href*='/dp/']")
        rows.append({
            "site": "amazon",
            "title": title.get_text(" ", strip=True),
            "price": price.get_text(strip=True) if price else "",
            "rating": rating.get_text(strip=True) if rating else "",
            "url": urljoin("https://www.amazon.in", link["href"]) if link and link.get("href") else "",
        })
    return rows


def parse_flipkart(html: str) -> list[dict]:
    """Flipkart class names are obfuscated, so anchor on product links ('/p/')
    and take the price by the rupee sign inside the surrounding card."""
    soup = BeautifulSoup(html, "html.parser")
    rows, seen = [], set()
    for a in soup.select('a[href*="/p/"]'):
        href = urljoin("https://www.flipkart.com", a["href"].split("?")[0])
        if href in seen:
            continue
        card = a
        for _ in range(4):
            if "₹" in card.get_text():
                break
            parent = card.parent
            if parent is None:
                break
            # Don't climb into a container that holds other products
            other = {x["href"].split("?")[0] for x in parent.select('a[href*="/p/"]')}
            if len(other) > 1:
                break
            card = parent
        text = card.get_text(" ", strip=True)
        price = re.search(r"₹\s?[\d,]+", text)
        if not price:
            continue
        title = (a.get("title") or "").strip()
        if not title:
            img = a.find("img")
            title = (img.get("alt") if img and img.get("alt") else "").strip()
        if not title:
            title = max((s.strip() for s in a.stripped_strings), key=len, default="")
        if not title:
            continue
        rating = re.search(r"\b[1-5]\.\d\b", text)
        seen.add(href)
        rows.append({
            "site": "flipkart",
            "title": title[:200],
            "price": price.group(0).replace(" ", ""),
            "rating": rating.group(0) if rating else "",
            "url": href,
        })
    return rows