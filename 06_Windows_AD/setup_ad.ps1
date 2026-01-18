<#
.SYNOPSIS
    Deploys a new Active Directory Domain Controller on Windows Server 2019.
.DESCRIPTION
    Installs AD DS, promotes the server, and configures basic OUs and Users.
#>

$DomainName = "corp.local"
$NetbiosName = "CORP"

# Install AD DS Role
Install-WindowsFeature -Name AD-Domain-Services -IncludeManagementTools

# Promote to DC
Install-ADDSForest `
    -DomainName $DomainName `
    -DomainNetbiosName $NetbiosName `
    -InstallDns:$true `
    -Force:$true

# --- Post-Reboot Configuration ---

# Create OUs
New-ADOrganizationalUnit -Name "HeadOffice" -Path "DC=corp,DC=local"
New-ADOrganizationalUnit -Name "IT_Admins" -Path "DC=corp,DC=local"

# Create User
New-ADUser `
    -Name "Pradip Pandey" `
    -GivenName "Pradip" `
    -Surname "Pandey" `
    -SamAccountName "p.pandey" `
    -UserPrincipalName "p.pandey@corp.local" `
    -Path "OU=IT_Admins,DC=corp,DC=local" `
    -AccountPassword (ConvertTo-SecureString "P@ssw0rd123!" -AsPlainText -Force) `
    -Enabled $true

Write-Host "AD Deployment Complete."
