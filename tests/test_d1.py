import pytest

from price_tracker.d1 import D1Client, D1Error


class FakeResponse:
    def __init__(self, payload, status=200):
        self.payload = payload
        self.status = status

    def raise_for_status(self):
        if self.status >= 400:
            raise RuntimeError("http error")

    def json(self):
        return self.payload


def test_d1_query_sends_bound_parameters(monkeypatch):
    client = D1Client("account", "database", "token")
    captured = {}

    def post(url, json, timeout):
        captured.update(url=url, json=json, timeout=timeout)
        return FakeResponse({"success": True, "result": [{"results": [{"id": 7}]}]})

    monkeypatch.setattr(client.session, "post", post)
    assert client.query("SELECT ?", [7]) == [{"id": 7}]
    assert captured["json"] == {"sql": "SELECT ?", "params": [7]}
    assert captured["url"].endswith("/accounts/account/d1/database/database/query")


def test_d1_query_raises_cloudflare_errors(monkeypatch):
    client = D1Client("account", "database", "token")
    monkeypatch.setattr(
        client.session, "post",
        lambda *args, **kwargs: FakeResponse({"success": False, "errors": [{"message": "bad"}]}),
    )
    with pytest.raises(D1Error, match="bad"):
        client.query("SELECT 1")


def test_d1_requires_credentials():
    with pytest.raises(ValueError):
        D1Client("", "database", "token")
