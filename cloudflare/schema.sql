PRAGMA foreign_keys = ON;

-- Namespaced tracker tables avoid collisions with legacy application tables
-- already present in the D1 database. CREATE IF NOT EXISTS preserves data.
CREATE TABLE IF NOT EXISTS tracker_products (
    id TEXT PRIMARY KEY,
    title TEXT NOT NULL,
    brand TEXT,
    category TEXT,
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS tracker_marketplace_listings (
    id TEXT PRIMARY KEY,
    product_id TEXT NOT NULL REFERENCES tracker_products(id),
    marketplace TEXT NOT NULL,
    external_id TEXT NOT NULL,
    product_url TEXT,
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(marketplace, external_id)
);

CREATE TABLE IF NOT EXISTS tracker_price_observations (
    id TEXT PRIMARY KEY,
    listing_id TEXT NOT NULL REFERENCES tracker_marketplace_listings(id),
    observed_at TEXT NOT NULL,
    current_price REAL NOT NULL CHECK(current_price > 0),
    mrp REAL CHECK(mrp IS NULL OR mrp > 0),
    currency TEXT NOT NULL DEFAULT 'INR',
    availability TEXT,
    discount_pct REAL,
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(listing_id, observed_at, current_price, mrp)
);

CREATE TABLE IF NOT EXISTS tracker_collection_runs (
    id TEXT PRIMARY KEY,
    source TEXT NOT NULL,
    status TEXT NOT NULL CHECK(status IN ('running','success','partial','failed')),
    started_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    finished_at TEXT,
    rows_read INTEGER NOT NULL DEFAULT 0,
    rows_inserted INTEGER NOT NULL DEFAULT 0,
    rows_rejected INTEGER NOT NULL DEFAULT 0,
    error_message TEXT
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

CREATE INDEX IF NOT EXISTS idx_tracker_listings_product
ON tracker_marketplace_listings(product_id);

CREATE INDEX IF NOT EXISTS idx_tracker_observations_listing_time
ON tracker_price_observations(listing_id, observed_at);
