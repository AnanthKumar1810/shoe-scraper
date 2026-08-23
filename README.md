# Bacca Bucci Shoe Scraper

Self-healing scraper built with Bright Data Scraper Studio for the Bacca Bucci best-seller shoe collection.

## What it does

Extracts product name, regular price, sale price, discount %, and stock availability.

## Scraper Studio usage

Collector ID `c_mt42u43rw0litcpqc` was created with Scraper Studio, which auto-generated the field-extraction logic from the target page - no manual selectors written.

## Self-healing

`refresh-shoes.ps1` runs the scraper, validates the output, and if validation fails (e.g. site layout changed), calls `bdata scraper heal` before retrying. Every run is logged to `refresh-log.txt`.

## Files

- `shoes.json` - structured output
- `refresh-shoes.ps1` - self-healing refresh script
- `shoes.html` - viewer webpage for the scraped data

## Running it

    powershell -ExecutionPolicy Bypass -File .\refresh-shoes.ps1

## Source

https://baccabucci.com/collections/bacca-bucci-best-seller-collection

## AI assistance disclosure

Built with assistance from Claude (Anthropic).
