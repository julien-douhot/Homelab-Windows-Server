<#
.SYNOPSIS
    Crée des utilisateurs et les ajoute à leurs groupes de sécurité respectifs.
.DESCRIPTION
    Crée Bruce Banner dans l'OU Comptabilité et l'ajoute au groupe GRP_Compta.
    Crée Vision dans l'OU RH et l'ajoute au groupe GRP_RH.
    Illustre la séparation des droits par département.
#>

Import-Module ActiveDirectory

$Password = ConvertTo-SecureString "P@ssw0rd123!" -AsPlainText -Force

# --- 1. Bruce Banner (Comptabilité) ---
$UserBanner = @{
    Name = "Bruce Banner"
    Sam = "B.Banner"
    OU = "OU=Comptabilité,DC=entreprise,DC=local"
    Group = "GRP_Compta"
}

# --- 2. Vision (RH) ---
$UserVision = @{
    Name = "Vision"
    Sam = "V.Vision"
    OU = "OU=RH,DC=entreprise,DC=local"
    Group = "GRP_RH"
}

# --- Création des utilisateurs ---
Write-Host "--- Création des utilisateurs ---" -ForegroundColor Cyan

foreach ($u in @($UserBanner, $UserVision)) {
    try {
        New-ADUser -Name $u.Name -SamAccountName $u.Sam -UserPrincipalName "$($u.Sam)@entreprise.local" `
                   -Path $u.OU -AccountPassword $Password -ChangePasswordAtLogon $false -Enabled $true -ErrorAction Stop
        Write-Host "Utilisateur $($u.Name) créé dans $($u.OU)." -ForegroundColor Green
    } catch {
        Write-Host "Erreur pour $($u.Name) : $_" -ForegroundColor Red
    }
}

# --- Création des groupes et ajout des membres ---
Write-Host "--- Création des groupes et ajout des membres ---" -ForegroundColor Cyan

foreach ($u in @($UserBanner, $UserVision)) {
    try {
        # Création du groupe s'il n'existe pas
        if (-not (Get-ADGroup -Filter "Name -eq '$($u.Group)'" -ErrorAction SilentlyContinue)) {
            New-ADGroup -Name $u.Group -GroupScope Global -GroupCategory Security -Path $u.OU -ErrorAction Stop
            Write-Host "Groupe $($u.Group) créé dans $($u.OU)." -ForegroundColor Green
        }
        
        # Ajout de l'utilisateur au groupe
        Add-ADGroupMember -Identity $u.Group -Members $u.Sam -ErrorAction Stop
        Write-Host "Utilisateur $($u.Name) ajouté au groupe $($u.Group)." -ForegroundColor Green
    } catch {
        Write-Host "Erreur pour le groupe $($u.Group) : $_" -ForegroundColor Red
    }
}

Write-Host "--- Opération terminée ---" -ForegroundColor Yellow
