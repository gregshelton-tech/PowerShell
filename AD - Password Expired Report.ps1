<#
.SYNOPSIS
    Lists users whose passwords expire within N days.

.EXAMPLE
    .\Get-ADPasswordExpiry.ps1 -Days 14 | Format-Table
#>
param(
    [int]$Days = 14,
    [string]$SearchBase
)
Import-Module ActiveDirectory

$props = 'samaccountname','displayname','mail','msDS-UserPasswordExpiryTimeComputed'
$filter = 'enabled -eq $true -and passwordneverexpires -eq $false'
$users = if ($SearchBase) {
    Get-ADUser -Filter * -SearchBase $SearchBase -Properties $props
} else {
    Get-ADUser -Filter * -Properties $props
}

$cutoff = (Get-Date).AddDays($Days)
$users |
    Where-Object {
        $_.'msDS-UserPasswordExpiryTimeComputed' -and
        ([datetime]::FromFileTime($_.'msDS-UserPasswordExpiryTimeComputed')) -lt $cutoff
    } |
    Select-Object SamAccountName, DisplayName, Mail,
        @{n='ExpiresOn';e={[datetime]::FromFileTime($_.'msDS-UserPasswordExpiryTimeComputed')}} |
    Sort-Object ExpiresOn
