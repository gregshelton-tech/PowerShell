<#
.SYNOPSIS
    Resolves a hostname and optionally verifies a specific record type.

.EXAMPLE
    .\Resolve-Host.ps1 -Name "example.com"
.EXAMPLE
    .\Resolve-Host.ps1 -Name "example.com" -Type A
#>
param(
    [Parameter(Mandatory)][string]$Name,
    [ValidateSet('A','AAAA','CNAME','MX','NS','TXT','SRV')]
    [string]$Type
)

if ($Type) {
    try {
        $ans = Resolve-DnsName -Name $Name -Type $Type -ErrorAction Stop
        $ans | Select-Object Name, Type, TTL, IPAddress, NameHost, Strings, NameExchange, Preference
    } catch {
        Write-Error "Failed to resolve $Name ($Type): $($_.Exception.Message)"
    }
} else {
    try {
        $ans = Resolve-DnsName -Name $Name -ErrorAction Stop
        $ans | Select-Object Name, Type, TTL, IPAddress, NameHost, Strings
    } catch {
        Write-Error "Failed to resolve $Name: $($_.Exception.Message)"
    }
}
