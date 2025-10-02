# AD - Create-User.ps1
param(
    [string]$UserName,
    [string]$OU = "OU=Users,DC=example,DC=local",
    [string]$Password = "P@ssw0rd123"
)

Import-Module ActiveDirectory
New-ADUser -Name $UserName -SamAccountName $UserName `
    -AccountPassword (ConvertTo-SecureString $Password -AsPlainText -Force) `
    -Enabled $true -Path $OU
Write-Host "User $UserName created successfully."
