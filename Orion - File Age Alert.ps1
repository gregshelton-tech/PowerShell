<#
.SYNOPSIS
    Counts the number of files older than a specified age (in minutes).

.DESCRIPTION
    Starting from a given folder path, this script recursively searches all subfolders.
    It counts files whose LastWriteTime is older than the number of minutes specified.

.PARAMETER Path
    The starting folder path to search (e.g., E:\Something1\Something2).

.PARAMETER Minutes
    The file age threshold in minutes. Files older than this are counted.

.EXAMPLE
    .\Count-OldFiles.ps1 -Path "E:\Logs" -Minutes 60

    Counts files in E:\Logs and subfolders that are older than 60 minutes.
#>

param(
    [Parameter(Mandatory = $true)]
    [string]$Path,

    [Parameter(Mandatory = $true)]
    [int]$Minutes
)

# Validate path
if (-not (Test-Path $Path)) {
    Write-Error "The specified path '$Path' does not exist."
    exit 1
}

# Calculate threshold
$threshold = (Get-Date).AddMinutes(-$Minutes)

# Get file count
$count = Get-ChildItem -Path $Path -Recurse -File -ErrorAction SilentlyContinue |
         Where-Object { $_.LastWriteTime -lt $threshold } |
         Measure-Object | Select-Object -ExpandProperty Count

Write-Output "Files older than $Minutes minutes in '$Path': $count"
