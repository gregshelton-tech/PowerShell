# AD - Reset-pw.ps1

param(
    [string]$UserName,
    [string]$Password = "TempPass!123"
)

Import-Module ActiveDirectory
Set-ADAccountPassword -Identity $UserName -Reset `
    -NewPassword (ConvertTo-SecureString $Password -AsPlainText -Force)
Unlock-ADAccount -Identity $UserName
Write-Host "Password reset and account unlocked for $UserName."
