from pathlib import Path

from upload_to_d1 import (
    build_sql,
    parse_price,
    parse_rating,
    read_csv_records,
    stable_id,
)


def test_parse_price_handles_inr_commas_and_decimals():
    assert parse_price("₹1,299") == 1299.0
    assert parse_price("₹1,299.50") == 1299.5
    assert parse_price("") is None


def test_parse_rating_handles_star_text():
    assert parse_rating("4.2 out of 5 stars") == 4.2
    assert parse_rating("") is None
    assert parse_rating("No rating") is None


def test_stable_ids_are_repeatable_and_namespaced():
    assert stable_id("p_", "wireless mouse") == stable_id("p_", "wireless mouse")
    assert stable_id("p_", "wireless mouse").startswith("p_")


def test_reader_recovers_unquoted_commas_in_product_title(tmp_path: Path):
    csv_file = tmp_path / "products.csv"
    csv_file.write_text(
        "site,title,price,rating,url\n"
        'amazon,Samsung Galaxy M07 Mobile (Black, 4GB RAM, 64GB Storage),'
        '₹7499,4.1 out of 5 stars,https://example.test/dp/ABC\n',
        encoding="utf-8",
    )

    records = read_csv_records(csv_file)

    assert len(records) == 1
    assert records[0]["title"] == (
        "Samsung Galaxy M07 Mobile (Black, 4GB RAM, 64GB Storage)"
    )
    assert records[0]["price"] == 7499.0
    assert records[0]["rating"] == 4.1


def test_reader_accepts_normal_quoted_csv_row(tmp_path: Path):
    csv_file = tmp_path / "products.csv"
    csv_file.write_text(
        'site,title,price,rating,url\n'
        'amazon,"Mouse, Wireless, Silent",₹597,4.2,https://example.test/item\n',
        encoding="utf-8",
    )
    records = read_csv_records(csv_file)
    assert len(records) == 1
    assert records[0]["title"] == "Mouse, Wireless, Silent"


def test_reader_rejects_unsupported_marketplace(tmp_path: Path):
    csv_file = tmp_path / "products.csv"
    csv_file.write_text(
        "site,title,price,rating,url\nbad source,Item,100,4.0,https://example.test\n",
        encoding="utf-8",
    )
    assert read_csv_records(csv_file) == []


def test_generated_sql_targets_tracker_schema_and_is_idempotent():
    records = [{
        "site": "amazon",
        "title": "Wireless Mouse",
        "normalized_title": "wireless mouse",
        "product_id": "p_abc",
        "listing_id": "l_abc",
        "price": 597.0,
        "rating": 4.2,
        "url": "https://example.test/item",
        "listing_key": "https://example.test/item",
    }]
    sql = build_sql([("abc123", "results_mobile.csv", records)])
    assert "INSERT OR IGNORE INTO tracker_products" in sql
    assert "tracker_marketplace_listings" in sql
    assert "tracker_price_observations" in sql
    assert "INSERT OR IGNORE INTO price_observation_imports" in sql
    assert "WHERE changes() = 1" in sql
    assert "INSERT INTO products" not in sql


def test_reader_accepts_authorized_source_slug(tmp_path: Path):
    csv_file = tmp_path / "catalog.csv"
    csv_file.write_text(
        "site,title,price,rating,url\n"
        "permitted-catalogue,Acme Headphones,2499,4.4,"
        "https://shop.example/products/acme\n",
        encoding="utf-8",
    )
    records = read_csv_records(csv_file)
    assert len(records) == 1
    assert records[0]["site"] == "permitted-catalogue"
