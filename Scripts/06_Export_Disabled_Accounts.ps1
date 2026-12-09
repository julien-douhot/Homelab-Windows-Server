<#
.SYNOPSIS
    Exporte la liste des comptes AD désactivés.
.DESCRIPTION
    Génère un fichier CSV listant tous les utilisateurs dont le compte est désactivé dans l'Active Directory.
    Utile pour un audit ou pour des vérifications de l'équipe support.
#>

Import-Module ActiveDirectory

$ExportPath = "$env:USERPROFILE\Desktop\Comptes_Desactives.csv"

Write-Host "Recherche des comptes désactivés..." -ForegroundColor Cyan

Get-ADUser -Filter {Enabled -eq $false} -Properties Name, SamAccountName, DistinguishedName, WhenChanged |
    Select-Object Name, SamAccountName, DistinguishedName, WhenChanged |
    Export-Csv -Path $ExportPath -NoTypeInformation -Encoding UTF8

Write-Host "Exportation terminée. Fichier créé ici : $ExportPath" -ForegroundColor Green
