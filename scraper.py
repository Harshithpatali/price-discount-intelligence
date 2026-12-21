"""Compatibility entry point for the permission-aware catalogue crawler.

The previous version contained direct Amazon.in and Flipkart scraping adapters.
Those adapters are intentionally retired. Configure permitted sources in
catalog_sources.json and run catalog_scraper.py instead.
"""
from catalog_scraper import main

if __name__ == "__main__":
    main()
