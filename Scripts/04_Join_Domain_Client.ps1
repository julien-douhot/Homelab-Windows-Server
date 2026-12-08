<#
.SYNOPSIS
    Script de jonction d'un client Windows au domaine Active Directory.
.DESCRIPTION
    Automatise l'ajout d'un poste de travail (CLI-01) au domaine d'entreprise (entreprise.local).
    Ce script doit être exécuté en tant qu'Administrateur local sur le poste client.
.NOTES
    Auteur : Julien Douhot
    Projet : Homelab - Active Directory
#>

# Définition des variables
$DomainName = "entreprise.local"
$DomainAdmin = "entreprise\Administrateur"

Write-Host "Début de la jonction au domaine $DomainName..." -ForegroundColor Cyan

# Exécution de la commande de jonction avec redémarrage automatique
try {
    Add-Computer -DomainName $DomainName -Credential $DomainAdmin -Restart -Force
    Write-Host "La jonction a été initiée avec succès. Le système va redémarrer." -ForegroundColor Green
}
catch {
    Write-Host "Erreur lors de la jonction au domaine : $_" -ForegroundColor Red
}
