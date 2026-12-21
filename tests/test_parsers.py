from parsers import is_blocked, parse_amazon, parse_flipkart


def test_amazon_parser_extracts_product_fields():
    html = """
    <div data-component-type="s-search-result">
      <h2><a href="/Logitech-M331/dp/B01"><span>Logitech M331 Silent Plus</span></a></h2>
      <span class="a-price"><span class="a-offscreen">₹799</span></span>
      <span class="a-icon-alt">4.5 out of 5 stars</span>
    </div>
    <div data-component-type="s-search-result">
      <h2><a href="/Logitech-M221/dp/B02"><span>Logitech M221</span></a></h2>
    </div>
    """
    rows = parse_amazon(html)
    assert len(rows) == 2
    assert rows[0]["title"] == "Logitech M331 Silent Plus"
    assert rows[0]["price"] == "₹799"
    assert rows[0]["rating"].startswith("4.5")
    assert rows[0]["url"] == "https://www.amazon.in/Logitech-M331/dp/B01"
    assert rows[1]["rating"] == ""


def test_flipkart_parser_extracts_products():
    html = """
    <div><a href="/logitech-m221/p/itm111" title="Logitech M221 Wireless Mouse">
      <span>Logitech M221 Wireless Mouse</span><span>₹649</span>
    </a></div>
    <div><a href="/hp-s1000/p/itm222" title="HP S1000 Plus Wireless Mouse">
      <span>HP S1000 Plus Wireless Mouse</span><span>₹1,199</span>
    </a></div>
    """
    rows = parse_flipkart(html)
    assert len(rows) == 2
    assert [r["title"] for r in rows] == [
        "Logitech M221 Wireless Mouse", "HP S1000 Plus Wireless Mouse"
    ]
    assert [r["price"] for r in rows] == ["₹649", "₹1,199"]


def test_block_detection():
    assert is_blocked("<html>Sorry, we just need to make sure you're not a robot</html>")
    assert not is_blocked("<html><body>Normal product listing</body></html>")
