# Hard-coded base path to RapidLog folders
$BasePath = "\\server\path1\path2"

# Get today's date in YYYYMMDD format
$todayString = (Get-Date).ToString("yyyyMMdd")

# Get all matching folders for today
$folders = Get-ChildItem -Path $BasePath -Directory -ErrorAction SilentlyContinue |
    Where-Object { $_.Name -match "^RapidLog\.$todayString\d{4}$" }

if (-not $folders) {
    Write-Output "statistic: 0"
    exit
}

# Pick the folder with the latest time (highest numeric suffix)
$latestFolder = $folders | Sort-Object Name -Descending | Select-Object -First 1

# Check if ImportComplete.txt exists
$importFile = Join-Path $latestFolder.FullName "ImportComplete.txt"

if (Test-Path $importFile) {
    Write-Output "statistic: 1"
} else {
    Write-Output "statistic: 0"
}
