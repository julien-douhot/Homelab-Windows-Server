<#
.SYNOPSIS
    Liste les utilisateurs inactifs dans l'Active Directory.
.DESCRIPTION
    Ce script interroge l'annuaire AD pour trouver les comptes qui ne se sont pas connectés depuis plus de 90 jours.
    Idéal pour un audit de sécurité ou un nettoyage d'annuaire.
#>

Import-Module ActiveDirectory

$DaysInactive = 90
$Time = (Get-Date).AddDays(-$DaysInactive)

Write-Host "Recherche des utilisateurs inactifs depuis plus de $DaysInactive jours..." -ForegroundColor Cyan

# On récupère les utilisateurs activés, on les trie par LastLogonDate et on filtre
Get-ADUser -Filter {Enabled -eq $true} -Properties Name, SamAccountName, LastLogonDate, DistinguishedName |
    Where-Object { $_.LastLogonDate -lt $Time -or $_.LastLogonDate -eq $null } |
    Select-Object Name, SamAccountName, LastLogonDate, DistinguishedName |
    Format-Table -AutoSize

Write-Host "Fin du rapport." -ForegroundColor Green
