# Script de suppression d'un utilisateur (Scénario de départ / Offboarding)
# Objectif : Supprimer proprement un compte utilisateur qui quitte l'entreprise.

$UtilisateurASupprimer = "b.banner" # Exemple : Bruce Banner quitte la compta

# Vérification de l'existence de l'utilisateur avant suppression
if (Get-ADUser -Filter "SamAccountName -eq '$UtilisateurASupprimer'" -ErrorAction SilentlyContinue) {
    
    # Suppression du compte (le -Confirm:$false évite la demande de confirmation)
    Remove-ADUser -Identity $UtilisateurASupprimer -Confirm:$false
    Write-Host "L'utilisateur $UtilisateurASupprimer a été supprimé avec succès." -ForegroundColor Green
    
} else {
    Write-Host "Erreur : L'utilisateur $UtilisateurASupprimer n'existe pas dans l'annuaire." -ForegroundColor Red
} 
