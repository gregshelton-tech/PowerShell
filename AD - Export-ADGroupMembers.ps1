<#
.SYNOPSIS
    Exports members of an AD group to CSV.

.EXAMPLE
    .\Export-ADGroupMembers.ps1 -Group "VPN-Users" -OutPath .\vpn-users.csv
#>
param(
    [Parameter(Mandatory)][string]$Group,
    [Parameter(Mandatory)][string]$OutPath
)
Import-Module ActiveDirectory

$members = Get-ADGroupMember -Identity $Group -Recursive -ErrorAction Stop |
           Where-Object {$_.ObjectClass -eq 'user'} |
           ForEach-Object { Get-ADUser $_.DistinguishedName -Properties mail,displayname,samaccountname }

$members | Select-Object SamAccountName, DisplayName, Mail |
    Export-Csv -Path $OutPath -NoTypeInformation -Encoding UTF8

Write-Host "Exported $($members.Count) users to $OutPath"
