$ErrorActionPreference = "Stop"
$collectorId = "c_mt42u43rw0litcpqc"
$targetUrl = "https://baccabucci.com/collections/bacca-bucci-best-seller-collection"
$outputFile = "$PSScriptRoot\shoes.json"
$logFile = "$PSScriptRoot\refresh-log.txt"
$timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

function Test-ScraperOutput($path) {
    if (-not (Test-Path $path)) { return $false }
    try {
        $data = Get-Content $path -Raw | ConvertFrom-Json
        if ($data.Count -eq 0) { return $false }
        if (-not $data[0].product_name -or -not $data[0].sale_price) { return $false }
        return $true
    } catch {
        return $false
    }
}

function Run-Scraper {
    bdata scraper run $collectorId $targetUrl --pretty | Out-File -Encoding utf8 $outputFile
}

Add-Content $logFile "[$timestamp] Starting refresh..."

Run-Scraper

if (Test-ScraperOutput $outputFile) {
    Add-Content $logFile "[$timestamp] Success on first attempt. Output validated."
} else {
    Add-Content $logFile "[$timestamp] Validation FAILED - output missing or malformed. Triggering self-heal..."
    bdata scraper heal $collectorId | Out-File -Append -Encoding utf8 $logFile

    Add-Content $logFile "[$timestamp] Retrying scrape after heal..."
    Run-Scraper

    if (Test-ScraperOutput $outputFile) {
        Add-Content $logFile "[$timestamp] Success after healing."
    } else {
        Add-Content $logFile "[$timestamp] FAILED even after healing. Manual review needed."
    }
}
