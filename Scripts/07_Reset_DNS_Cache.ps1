<#
.SYNOPSIS
    Vide le cache DNS sur un ordinateur distant.
.PARAMETER ComputerName
    Le nom de l'ordinateur distant sur lequel agir.
#>

param (
    [Parameter(Mandatory=$true)]
    [string]$ComputerName
)

Write-Host "Tentative de vidage du cache DNS sur $ComputerName..." -ForegroundColor Cyan

try {
    # On utilise Invoke-Command pour lancer la commande à distance
    Invoke-Command -ComputerName $ComputerName -ScriptBlock {
        ipconfig /flushdns
    } -ErrorAction Stop
    Write-Host "Cache DNS vidé avec succès sur $ComputerName." -ForegroundColor Green
}
catch {
    Write-Host "Erreur lors de la connexion à $ComputerName. Vérifiez que le PC est allumé et que WinRM est activé." -ForegroundColor Red
    Write-Host $_.Exception.Message
}
