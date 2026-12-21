from catalog_scraper import host_allowed, normalized, parse_products


def test_parse_schema_product_json_ld():
    html = """
    <script type="application/ld+json">
    {
      "@context": "https://schema.org",
      "@type": "Product",
      "name": "Acme Wireless Headphones",
      "brand": {"@type": "Brand", "name": "Acme"},
      "sku": "ACME-001",
      "offers": {"@type": "Offer", "price": "2499.00", "priceCurrency": "INR"},
      "aggregateRating": {"@type": "AggregateRating", "ratingValue": "4.4"}
    }
    </script>
    """
    rows = parse_products(html, "https://shop.example/products/acme", "permitted-shop")
    assert len(rows) == 1
    assert rows[0]["site"] == "permitted-shop"
    assert rows[0]["title"] == "Acme Wireless Headphones"
    assert rows[0]["price"] == "2499.0"
    assert rows[0]["rating"] == "4.4"
    assert rows[0]["_gtin"] == "ACME-001"


def test_parse_product_without_price_is_skipped():
    html = '<script type="application/ld+json">{"@type":"Product","name":"No price"}</script>'
    assert parse_products(html, "https://shop.example/p/1", "shop") == []


def test_domain_allowlist_requires_exact_or_subdomain_match():
    assert host_allowed("https://shop.example.com/p/1", ["example.com"])
    assert not host_allowed("https://example.com.attacker.test/p/1", ["example.com"])


def test_normalized_identity_is_stable():
    assert normalized("  ACME  Wireless-Headphones ") == "acme wireless headphones"
