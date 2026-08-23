# Bacca Bucci Shoe Scraper

A self-healing web scraper built with Bright Data Scraper Studio that pulls product data from the Bacca Bucci best-seller shoe collection.

## What it does

Extracts the following fields for each shoe: product name, regular price, sale price, discount percentage, and stock availability.

## How Bright Data Scraper Studio is used

The scraper (Collector ID: c_mt42u43rw0litcpqc) was created with Scraper Studio, which inspected the target page and generated the field-extraction logic automatically. No manual HTML/CSS selectors were written.

## Self-healing

refresh-shoes.ps1 runs the scraper and validates the output, checking that records exist and contain expected fields like product_name. If validation fails (e.g. the site's layout changed), it automatically calls bdata scraper heal to re-derive the field mapping, then retries the scrape. Every run is logged with a timestamp to refresh-log.txt.

## Source

https://baccabucci.com/collections/bacca-bucci-best-seller-collection

## Running it

Run: powershell -ExecutionPolicy Bypass -File .\refresh-shoes.ps1

Output is saved to shoes.json. Run history is in refresh-log.txt.

## AI assistance disclosure

Built with assistance from Claude (Anthropic) for scripting and structuring the self-heal logic.
