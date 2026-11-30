# Script de création des utilisateurs du labo (Active Directory)
# Emplacement : OU=Direction, OU=Comptabilite, OU=IT, OU=RH

$MotDePasse = ConvertTo-SecureString "VotreMotDePasseTemporaire!" -AsPlainText -Force

# 1. Direction
New-ADUser -Name "Tony Stark" -GivenName "Tony" -Surname "Stark" `
           -SamAccountName "t.stark" -UserPrincipalName "t.stark@entreprise.local" `
           -Path "OU=Direction,DC=entreprise,DC=local" `
           -AccountPassword $MotDePasse -ChangePasswordAtLogon $true -Enabled $true

# 2. Comptabilité
New-ADUser -Name "Bruce Banner" -GivenName "Bruce" -Surname "Banner" `
           -SamAccountName "b.banner" -UserPrincipalName "b.banner@entreprise.local" `
           -Path "OU=Comptabilite,DC=entreprise,DC=local" `
           -AccountPassword $MotDePasse -ChangePasswordAtLogon $true -Enabled $true

# 3. IT
New-ADUser -Name "Peter Parker" -GivenName "Peter" -Surname "Parker" `
           -SamAccountName "p.parker" -UserPrincipalName "p.parker@entreprise.local" `
           -Path "OU=IT,DC=entreprise,DC=local" `
           -AccountPassword $MotDePasse -ChangePasswordAtLogon $true -Enabled $true

# 4. RH
New-ADUser -Name "Vision" -GivenName "Vision" -Surname " " `
           -SamAccountName "vision" -UserPrincipalName "vision@entreprise.local" `
           -Path "OU=RH,DC=entreprise,DC=local" `
           -AccountPassword $MotDePasse -ChangePasswordAtLogon $true -Enabled $true

Write-Host "Avengers RASSEMBLEMENT !" -ForegroundColor Green
