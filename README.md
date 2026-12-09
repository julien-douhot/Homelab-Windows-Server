# 🖥️ Homelab: Windows Server 2025 et Active Directory

## Objectif
Simuler un environnement d'entreprise pour maîtriser la gestion d'un annuaire Active Directory, le réseau et la sécurité, ainsi que l'automatisation de tâches répétitives via des scripts PowerShell.

## 🛠️ Stack Technique
* **Hôte :** MacBook Pro (Intel 2019) - macOS
* **Hyperviseur :** VMware Fusion (NAT - VMnet8)
* **Serveur :** Windows Server 2025 Standard (Desktop Experience) - `SRV-1`
* **Client :** Windows 11 Entreprise (Machine virtuelle `CLI-01`)
* **Réseau :** Sous-réseau personnalisé `192.168.4.0/24`
* **Domaine Active Directory :** `entreprise.local`

## 🗺️ Architecture Réseau
Voici la topologie de mon environnement de labo :

```mermaid
graph TD
    subgraph "Réseau Hôte (MacBook Pro)"
        Internet((Internet))
    end

    subgraph "VMware Fusion - VMnet8 (NAT)"
        Gateway[Passerelle NAT<br>192.168.4.2]
        
        subgraph "Serveur Active Directory"
            SRV1[SRV-1<br>Windows Server 2025<br>IP: 192.168.4.10<br>Rôles: AD DS, DNS, DHCP]
        end

        subgraph "Postes Clients"
            CLI01[CLI-01<br>Windows 11 Entreprise<br>IP: 192.168.4.24]
        end
    end

    Internet --- Gateway
    Gateway --- SRV1
    Gateway --- CLI01
    SRV1 -.->|Authentification & DNS| CLI01
```

## 📝 Progression du Lab
- [x] Installation de Windows Server 2025
- [x] Configuration IP statique du serveur (192.168.4.10)
- [x] Installation des rôles AD DS, DHCP, DNS
- [x] Promotion en Contrôleur de Domaine (`entreprise.local`)
- [x] Création des utilisateurs et groupes via scripts PowerShell
- [x] Installation et configuration IP du client Windows 11 (CLI-01)
- [x] Jonction du client Windows 11 au domaine `entreprise.local`
- [x] Validation de la connexion avec un compte utilisateur du domaine 
- [ ] Configuration du DHCP pour les futurs clients
- [ ] Création de GPO (Group Policy Objects) de base

## 📜 Liste des scripts PowerShell
Voici les scripts d'automatisation Active Directory créés pour ce labo et le support informatique en général :

* **`01_Create_Users.ps1`** : Création en masse des utilisateurs de base (Direction, Compta, IT, RH).
* **`02_Assign_Attribution_droits_transverses.ps1`** : Attribution de droits transverses. Crée le groupe `IT_Admins` et y ajoute Tony Stark.
* **`03_Delete_User.ps1`** : Script de suppression sécurisée d'un utilisateur (Offboarding).
* **`04_Join_Domain_Client.ps1`** : Commande automatisée de jonction d'un client au domaine via PowerShell (`Add-Computer`).
* **`05_Get_Inactive_Users.ps1`** : Audit des comptes utilisateurs inactifs depuis plus de 90 jours.
* **`06_Export_Disabled_Accounts.ps1`** : Export CSV des comptes désactivés pour audit.
* **`07_Reset_DNS_Cache.ps1`** : Vidage du cache DNS à distance sur un poste client.
* **`08_Get_Computer_Info.ps1`** : Récupération des informations système d'un PC distant (IP, disque, RAM).
* **`09_Unlock_Account.ps1`** : Déverrouillage rapide d'un compte utilisateur bloqué dans l'AD.

##💡 Notes d'Architecture
Jonction manuelle vs Automatisation : La jonction manuelle via l'interface graphique (GUI) est utile pour l'apprentissage, mais n'est pas scalable en entreprise. En production, l'intégration se fait via PowerShell (Add-Computer), des GPO, ou des outils de déploiement comme Microsoft Intune / SCCM.
