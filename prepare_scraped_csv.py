
import re
import pandas as pd
from urllib.parse import urlparse
from pathlib import Path

source = Path("data/my_products.csv")
output = Path("data/normalized_products.csv")

df = pd.read_csv(source)

def parse_price(value):
    if pd.isna(value):
        return None
    cleaned = re.sub(r"[^0-9.]", "", str(value).replace(",", ""))
    return float(cleaned) if cleaned else None

def extract_id(url, title):
    if pd.notna(url) and str(url).strip():
        path = urlparse(str(url)).path
        match = re.search(r"/dp/([A-Z0-9]+)", path)
        if match:
            return match.group(1)
        match = re.search(r"/p/([A-Za-z0-9]+)", path)
        if match:
            return match.group(1)
    # Stable fallback when URL is missing
    import hashlib
    return hashlib.sha256(str(title).strip().lower().encode()).hexdigest()[:20]

df["marketplace"] = df["site"].str.lower().str.strip()
df["external_id"] = [
    extract_id(url, title)
    for url, title in zip(df["url"], df["title"])
]
df["current_price"] = df["price"].map(parse_price)
df["product_url"] = df["url"]
df["rating"] = pd.to_numeric(
    df["rating"].astype(str).str.extract(r"([\d.]+)")[0],
    errors="coerce"
)
df["currency"] = "INR"

df = df[
    ["marketplace", "external_id", "title", "current_price",
     "currency", "product_url", "rating"]
]

output.parent.mkdir(parents=True, exist_ok=True)
df.to_csv(output, index=False)

print(f"Prepared {len(df)} product records: {output}")
