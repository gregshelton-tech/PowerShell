<#
.SYNOPSIS
    Creates AD users from a CSV.

.EXAMPLE
    .\AD - Bulk User Create.ps1 -Path .\users.csv -WhatIf
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [Parameter(Mandatory)]
    [string]$Path
)
Import-Module ActiveDirectory

if (-not (Test-Path $Path)) { throw "CSV not found: $Path" }
$rows = Import-Csv -Path $Path

foreach ($r in $rows) {
    $params = @{
        SamAccountName  = $r.SamAccountName
        GivenName       = $r.GivenName
        Surname         = $r.Surname
        Name            = $r.DisplayName
        DisplayName     = $r.DisplayName
        UserPrincipalName = "$($r.SamAccountName)@$(Get-ADDomain).DNSRoot"
        Enabled         = $true
        Path            = $r.OU
        AccountPassword = (ConvertTo-SecureString ($r.Password) -AsPlainText -Force)
        EmailAddress    = $r.Email
        ChangePasswordAtLogon = $true
    }
    if ($PSCmdlet.ShouldProcess($r.SamAccountName, 'Create AD user')) {
        New-ADUser @params
    }
}
Write-Host "Processed $($rows.Count) rows."
