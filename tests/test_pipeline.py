import pandas as pd
import pytest

from price_tracker.pipeline import normalize_frame


def test_normalize_calculates_discount():
    frame = pd.DataFrame([{
        "marketplace": "demo", "external_id": "1", "title": "Mouse",
        "current_price": "80", "mrp": "100",
    }])
    normalized, rejected = normalize_frame(frame)
    assert rejected == 0
    assert normalized.iloc[0]["discount_pct"] == 20.0
    assert normalized.iloc[0]["currency"] == "INR"


def test_invalid_price_is_rejected():
    frame = pd.DataFrame([{
        "marketplace": "demo", "external_id": "1", "title": "Mouse",
        "current_price": "-2",
    }])
    normalized, rejected = normalize_frame(frame)
    assert normalized.empty
    assert rejected == 1


def test_missing_required_column_raises():
    with pytest.raises(ValueError, match="missing required columns"):
        normalize_frame(pd.DataFrame([{"title": "Mouse"}]))


def test_duplicate_empty_text_is_rejected():
    frame = pd.DataFrame([{
        "marketplace": " ", "external_id": "1", "title": "Mouse",
        "current_price": "10",
    }])
    normalized, rejected = normalize_frame(frame)
    assert normalized.empty
    assert rejected == 1


def test_optional_blank_csv_fields_become_none():
    frame = pd.DataFrame([{
        "marketplace": "demo", "external_id": "1", "title": "Mouse",
        "current_price": "80", "mrp": "100", "brand": float("nan"),
        "category": float("nan"), "product_url": float("nan"),
        "availability": float("nan"),
    }])
    normalized, rejected = normalize_frame(frame)
    assert rejected == 0
    row = normalized.iloc[0]
    assert row["brand"] is None
    assert row["category"] is None
    assert row["product_url"] is None
    assert row["availability"] is None


def test_infinite_price_is_rejected():
    frame = pd.DataFrame([{
        "marketplace": "demo", "external_id": "1", "title": "Mouse",
        "current_price": float("inf"),
    }])
    normalized, rejected = normalize_frame(frame)
    assert normalized.empty
    assert rejected == 1
