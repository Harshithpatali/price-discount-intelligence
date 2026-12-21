import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
from parsers import is_blocked, parse_amazon, parse_flipkart

FX = Path(__file__).resolve().parent.parent / "fixtures"
read = lambda n: (FX / n).read_text(encoding="utf-8")


def test_amazon():
    rows = parse_amazon(read("amazon_sample.html"))
    assert len(rows) == 2
    assert rows[0]["title"].startswith("Logitech M331")
    assert rows[0]["price"] == "₹799" and rows[0]["rating"].startswith("4.5")
    assert rows[0]["url"] == "https://www.amazon.in/Logitech-M331/dp/B01"
    assert rows[1]["rating"] == ""


def test_flipkart():
    rows = parse_flipkart(read("flipkart_sample.html"))
    titles = [r["title"] for r in rows]
    assert titles == ["Logitech M221 Wireless Mouse", "HP S1000 Plus Wireless Mouse"]
    assert rows[0]["price"] == "₹649" and rows[1]["price"] == "₹1,199"
    assert rows[0]["url"] == "https://www.flipkart.com/logitech-m221/p/itm111"  # deduped, query stripped


def test_block_detection():
    assert is_blocked(read("amazon_blocked.html"))
    # a normal page that merely references "captcha" in a script tag must NOT count as blocked
    assert not is_blocked(read("flipkart_sample.html"))
    assert not is_blocked(read("amazon_sample.html"))
