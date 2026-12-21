"""Small Cloudflare D1 REST API client."""
from typing import Any, Sequence

import requests


class D1Error(RuntimeError):
    """Raised when Cloudflare D1 rejects a query."""


class D1Client:
    def __init__(self, account_id: str, database_id: str, api_token: str, timeout: int = 30):
        if not all((account_id, database_id, api_token)):
            raise ValueError("account_id, database_id, and api_token are required")
        self.url = (
            "https://api.cloudflare.com/client/v4/accounts/"
            f"{account_id}/d1/database/{database_id}/query"
        )
        self.session = requests.Session()
        self.session.headers.update({
            "Authorization": f"Bearer {api_token}",
            "Content-Type": "application/json",
        })
        self.timeout = timeout

    def query(self, sql: str, params: Sequence[Any] | None = None) -> list[dict[str, Any]]:
        response = self.session.post(
            self.url,
            json={"sql": sql, "params": list(params or [])},
            timeout=self.timeout,
        )
        response.raise_for_status()
        payload = response.json()
        if not payload.get("success"):
            errors = payload.get("errors", [])
            raise D1Error(f"D1 query failed: {errors}")
        results = payload.get("result") or []
        if not results:
            return []
        return results[0].get("results", [])
