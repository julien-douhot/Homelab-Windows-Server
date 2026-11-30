# 🖥️ Homelab: Windows Server 2025 & Active Directory

## Objectif
Simulation d'un environnement d'entreprise pour maîtriser la gestion d'un annuaire Active Directory, le réseau et la sécurité ainsi que l'automatisation de tache répétitive via des scripts.

## 🛠️ Stack Technique
* **Hôte :** MacBook Pro (Intel 2019) - macOS
* **Hyperviseur :** VMware Fusion 26H1
* **Serveur :** Windows Server 2025 Standard (Desktop Experience)
* **Réseau :** Sous-réseau personnalisé `192.168.4.0/24` (NAT)

## 🗺️ Architecture Réseau
*(Colle ici ton schéma Mermaid plus tard)*

## 📝 Progression du Lab
- [x] Installation de Windows Server 2025
- [x] Configuration IP statique (192.168.4.10)
- [x] Installation des rôles AD DS, DHCP, DNS
- [x] Promotion en Contrôleur de Domaine (lab.local)
- [ ] Création des utilisateurs et groupes
- [ ] Configuration du DHCP
- [ ] Jointure d'un client Windows 11 au domaine


# 📜 Liste des scripts PowerShell

Voici les scripts d'automatisation Active Directory créés pour ce labo :

* **`01_Create_Users.ps1`** : Création en masse des utilisateurs de base (Direction, Compta, IT, RH).
* **`02_Assign_Attribution_droits_transverses.ps1`** : Attribution de droits transverses. Crée le groupe `IT_Admins` et y ajoute Tony Stark (bien qu'il soit dans l'OU Direction).
* **`03_Delete_User.ps1`** : Script de suppression sécurisée d'un utilisateur (Offboarding).
