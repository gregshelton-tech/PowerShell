# AD - Backup IIS Website Config.ps1
param(
    [string]$SiteName = "Default Web Site",
    [string]$BackupFolder = "C:\IISBackups"
)

if (!(Test-Path $BackupFolder)) { New-Item -ItemType Directory -Path $BackupFolder }

$timestamp = Get-Date -Format "yyyyMMdd-HHmmss"
$appCmd = "$env:windir\system32\inetsrv\appcmd.exe"

& $appCmd list site "$SiteName" /config /xml > "$BackupFolder\$SiteName-$timestamp.xml"
Write-Host "Backup created for IIS site $SiteName at $BackupFolder."
