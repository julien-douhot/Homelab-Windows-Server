# 🖥️ Homelab: Windows Server 2025 & Active Directory

## Objectif
Simulation d'un environnement d'entreprise pour maîtriser la gestion d'un annuaire Active Directory, le réseau et la sécurité, ainsi que l'automatisation de tâches répétitives via des scripts.

## 🛠️ Stack Technique
* **Hôte :** MacBook Pro (Intel 2019) - macOS
* **Hyperviseur :** VMware Fusion (NAT - VMnet8)
* **Serveur :** Windows Server 2025 Standard (Desktop Experience) - `SRV-1`
* **Client :** Windows 11 (Machine virtuelle `CLI-01`)
* **Réseau :** Sous-réseau personnalisé `192.168.4.0/24`
* **Domaine Active Directory :** `entreprise.local`

## 🗺️ Architecture Réseau (Résumé)
* **Passerelle (VMware Fusion NAT) :** `192.168.4.2`
* **Contrôleur de Domaine (SRV-1) :** `192.168.4.10` (DNS et DHCP)
* **Poste Client (CLI-01) :** `192.168.4.24`

## 📝 Progression du Lab
- [x] Installation de Windows Server 2025
- [x] Configuration IP statique du serveur (192.168.4.10)
- [x] Installation des rôles AD DS, DHCP, DNS
- [x] Promotion en Contrôleur de Domaine (`entreprise.local`)
- [x] Création des utilisateurs et groupes via scripts PowerShell
- [x] Installation et configuration IP du client Windows 11 (CLI-01)
- [x] Jonction du client Windows 11 au domaine `entreprise.local`
- [ ] Configuration du DHCP pour les futurs clients
- [ ] Création de GPO (Group Policy Objects) de base

## 📜 Liste des scripts PowerShell
Voici les scripts d'automatisation Active Directory créés pour ce labo :

* **`01_Create_Users.ps1`** : Création en masse des utilisateurs de base (Direction, Compta, IT, RH).
* **`02_Assign_Attribution_droits_transverses.ps1`** : Attribution de droits transverses. Crée le groupe `IT_Admins` et y ajoute Tony Stark.
* **`03_Delete_User.ps1`** : Script de suppression sécurisée d'un utilisateur (Offboarding).
* **`04_Join_Domain_Client.ps1`** : Commande automatisée de jonction d'un client au domaine via PowerShell (`Add-Computer`).
