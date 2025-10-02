<#
.SYNOPSIS
    Tests TCP connectivity to a host:port.

.EXAMPLE
    .\Test-TcpPort.ps1 -Host example.com -Port 443
#>
param(
    [Parameter(Mandatory)][string]$Host,
    [Parameter(Mandatory)][int]$Port,
    [int]$TimeoutMs = 3000
)
try {
    $client = New-Object System.Net.Sockets.TcpClient
    $iar = $client.BeginConnect($Host, $Port, $null, $null)
    $ok = $iar.AsyncWaitHandle.WaitOne($TimeoutMs, $false)
    if ($ok -and $client.Connected) {
        $client.EndConnect($iar)
        Write-Output "OPEN: $Host:$Port"
    } else {
        Write-Output "CLOSED/TIMEOUT: $Host:$Port"
    }
} catch {
    Write-Output "ERROR: $Host:$Port - $($_.Exception.Message)"
} finally {
    if ($client) { $client.Close() }
}
