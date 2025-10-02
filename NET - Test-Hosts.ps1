<#
.SYNOPSIS
    Pings a list of hosts or every IP in a CIDR.

.EXAMPLE
    .\Test-Hosts.ps1 -ListPath .\hosts.txt
.EXAMPLE
    .\Test-Hosts.ps1 -Cidr "192.168.1.0/29"
#>
[CmdletBinding()]
param(
    [string]$ListPath,
    [string]$Cidr
)

function Get-IPsFromCidr([string]$cidr) {
    Add-Type -AssemblyName System.Net.IPAddress
    $parts = $cidr -split '/'
    $base = [System.Net.IPAddress]::Parse($parts[0]).GetAddressBytes()
    $prefix = [int]$parts[1]
    $mask = [uint32]([uint32]::MaxValue -shl (32 - $prefix))
    $start = [BitConverter]::ToUInt32(($base[3..0]),0) -band $mask
    $hostCount = [math]::Pow(2,(32-$prefix)) - 2
    for ($i=1; $i -le $hostCount; $i++) {
        $ip = [BitConverter]::GetBytes([uint32]($start + $i))
        [array]::Reverse($ip)
        ([System.Net.IPAddress]::new($ip)).ToString()
    }
}

$targets = @()
if ($ListPath)   { $targets += Get-Content -Path $ListPath | Where-Object { $_.Trim() } }
if ($Cidr)       { $targets += Get-IPsFromCidr $Cidr }
if (-not $targets) { throw "Provide -ListPath or -Cidr" }

$results = foreach ($t in $targets) {
    $ok = Test-Connection -ComputerName $t -Count 1 -Quiet -ErrorAction SilentlyContinue
    [PSCustomObject]@{ Target=$t; Reachable=$ok }
}
$results | Sort-Object Target | Format-Table -AutoSize
