<#
.SYNOPSIS
    Déverrouille un compte utilisateur bloqué dans l'AD.
.PARAMETER Username
    Le SamAccountName de l'utilisateur (ex: t.stark).
#>

param (
    [Parameter(Mandatory=$true)]
    [string]$Username
)

Write-Host "Tentative de déverrouillage du compte : $Username..." -ForegroundColor Cyan

try {
    Unlock-ADAccount -Identity $Username -ErrorAction Stop
    Write-Host "Le compte $Username a été déverrouillé avec succès." -ForegroundColor Green
}
catch {
    Write-Host "Erreur : Impossible de déverrouiller $Username. Vérifiez que le nom d'utilisateur est correct." -ForegroundColor Red
}
