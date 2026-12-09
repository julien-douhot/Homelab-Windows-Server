# Script d'attribution de droits transverses
# Objectif : Créer le groupe IT_Admins et y ajouter un utilisateur existant (Tony Stark) pour que cette utilisateur puisse avoir accès à deux groupes différents

$UtilisateurCible = "t.stark"
$NomDuGroupe = "IT_Admins" 

# 1. Vérifier que l'utilisateur existe avant de faire quoi que ce soit
if (Get-ADUser -Filter "SamAccountName -eq '$UtilisateurCible'" -ErrorAction SilentlyContinue) {
    
    # 2. Vérifier si le groupe existe déjà, sinon le créer
    if (-not (Get-ADGroup -Filter "Name -eq '$NomDuGroupe'" -ErrorAction SilentlyContinue)) {
        New-ADGroup -Name $NomDuGroupe -GroupScope Global -GroupCategory Security -Path "OU=IT,DC=entreprise,DC=local"
        Write-Host "Groupe $NomDuGroupe créé avec succès." -ForegroundColor Yellow
    }

    # 3. Ajouter l'utilisateur au groupe
    Add-ADGroupMember -Identity $NomDuGroupe -Members $UtilisateurCible
    Write-Host "L'utilisateur $UtilisateurCible a été ajouté au groupe $NomDuGroupe." -ForegroundColor Green

} else {
    Write-Host "Erreur : L'utilisateur $UtilisateurCible n'existe pas. Veuillez d'abord le créer." -ForegroundColor Red
}
