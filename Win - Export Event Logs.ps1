# AD - Export Event Logs.ps1
param(
    [string]$LogName = "System",
    [string]$Path = "C:\Logs\SystemLog.evtx"
)

Export-EventLog -LogName $LogName -Path $Path
Write-Host "Exported $LogName log to $Path."
