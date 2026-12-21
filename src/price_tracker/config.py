"""Environment-backed application configuration."""
from dataclasses import dataclass
import os


@dataclass(frozen=True)
class Settings:
    api_token: str
    account_id: str
    database_id: str
    parquet_dir: str = "data/parquet"

    @classmethod
    def from_env(cls, require_d1: bool = True) -> "Settings":
        token = os.getenv("CLOUDFLARE_API_TOKEN", "")
        account = os.getenv("CLOUDFLARE_ACCOUNT_ID", "")
        database = os.getenv("D1_DATABASE_ID", "")
        if require_d1 and not all((token, account, database)):
            missing = [
                name for name, value in (
                    ("CLOUDFLARE_API_TOKEN", token),
                    ("CLOUDFLARE_ACCOUNT_ID", account),
                    ("D1_DATABASE_ID", database),
                ) if not value
            ]
            raise ValueError("Missing required environment variables: " + ", ".join(missing))
        return cls(
            api_token=token,
            account_id=account,
            database_id=database,
            parquet_dir=os.getenv("PARQUET_DIR", "data/parquet"),
        )
