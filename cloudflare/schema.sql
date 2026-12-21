PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS products (
    product_id INTEGER PRIMARY KEY AUTOINCREMENT,
    normalized_title TEXT NOT NULL UNIQUE,
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS marketplace_listings (
    listing_id INTEGER PRIMARY KEY AUTOINCREMENT,
    product_id INTEGER NOT NULL,
    marketplace TEXT NOT NULL,
    listing_key TEXT NOT NULL UNIQUE,
    title TEXT NOT NULL,
    url TEXT,
    first_seen_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_seen_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE IF NOT EXISTS price_observations (
    observation_id INTEGER PRIMARY KEY AUTOINCREMENT,
    listing_id INTEGER NOT NULL,
    price REAL NOT NULL CHECK (price > 0),
    rating REAL CHECK (rating IS NULL OR (rating >= 0 AND rating <= 5)),
    observed_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    source_file TEXT,
    FOREIGN KEY (listing_id) REFERENCES marketplace_listings(listing_id)
);

CREATE TABLE IF NOT EXISTS collection_runs (
    run_id INTEGER PRIMARY KEY AUTOINCREMENT,
    source_file TEXT NOT NULL,
    rows_imported INTEGER NOT NULL DEFAULT 0,
    imported_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS csv_imports (
    file_hash TEXT PRIMARY KEY,
    source_file TEXT NOT NULL,
    rows_imported INTEGER NOT NULL,
    imported_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS price_observation_imports (
    file_hash TEXT NOT NULL,
    listing_key TEXT NOT NULL,
    imported_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (file_hash, listing_key)
);

CREATE INDEX IF NOT EXISTS idx_listings_product
ON marketplace_listings(product_id);

CREATE INDEX IF NOT EXISTS idx_observations_listing_time
ON price_observations(listing_id, observed_at);
