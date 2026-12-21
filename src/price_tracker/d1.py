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
        try:
            payload = response.json()
        except ValueError:
            payload = {"errors": [{"message": response.text[:1000]}]}

        status_code = getattr(response, "status_code", getattr(response, "status", 200))
        response_text = getattr(response, "text", "")
        if status_code >= 400 or not payload.get("success"):
            errors = payload.get("errors", [])
            detail = errors or response_text[:1000] or payload
            raise D1Error(f"D1 HTTP {status_code}: {detail}")
        results = payload.get("result") or []
        if not results:
            return []
        return results[0].get("results", [])
