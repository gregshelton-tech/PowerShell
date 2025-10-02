<#
.SYNOPSIS
    Finds inactive users (no logon in N days) and/or disabled users.

.EXAMPLE
    .\Get-ADInactiveUsers.ps1 -InactiveDays 90 -IncludeDisabled
#>
param(
    [int]$InactiveDays = 90,
    [switch]$IncludeDisabled,
    [string]$SearchBase
)
Import-Module ActiveDirectory

$when = (Get-Date).AddDays(-$InactiveDays)
$props = 'samaccountname','displayname','enabled','lastlogondate'
$users = if ($SearchBase) {
    Get-ADUser -Filter * -SearchBase $SearchBase -Properties $props
} else {
    Get-ADUser -Filter * -Properties $props
}

$inactive = $users | Where-Object { $_.LastLogonDate -lt $when -or -not $_.LastLogonDate }
if ($IncludeDisabled) {
    $inactive += $users | Where-Object { -not $_.Enabled }
    $inactive = $inactive | Sort-Object SamAccountName -Unique
}

$inactive |
    Select-Object SamAccountName, DisplayName, Enabled,
        @{n='LastLogonDate';e={$_.LastLogonDate}} |
    Sort-Object Enabled, LastLogonDate
