# 🚑 Journal de Dépannage (Troubleshooting)

## Problème 1 : Impossible de modifier le réseau NAT sur Mac
* **Symptôme** : L'interface graphique de VMware Fusion sur macOS ne permet pas de changer le sous-réseau (VMnet8) via les préférences.
* **Solution** : Modification manuelle du fichier de configuration via le Terminal.
* **Commande** : `sudo nano "/Library/Preferences/VMware Fusion/networking"`
* **Modification** : `answer VNET_8_HOSTONLY_SUBNET 192.168.4.0`
* **Résultat** : Le réseau virtuel utilise bien le sous-réseau `192.168.4.0/24`.

## Problème 2 : Différence d'environnement (Passerelle NAT sur Mac vs Windows)
* **Contexte** : Le tutoriel original (sur VMware Workstation Windows) configure la passerelle sur `192.168.4.254`. 
* **Observation** : Sur macOS (VMware Fusion), la passerelle NAT par défaut créée par l'hyperviseur est `192.168.4.2`. 
* **Compréhension** : Si le serveur Windows cherche la passerelle à `.254`, il n'a pas accès à Internet. Il faut donc adapter la configuration IP du serveur pour pointer vers la vraie passerelle de l'hyperviseur (`.2`). 
* **Résultat** : L'accès Internet est fonctionnel et l'architecture réseau est comprise.

## Problème 3 : Erreur DNS et inadéquation des adresses IP (Client / Serveur)
* **Symptôme** : Le client Windows 11 (CLI-01) n'a pas accès à Internet et affiche l'erreur `DNS_PROBE_FINISHED_BAD_CONFIG` dans Edge. Le `ping` vers le serveur échoue ("Hôte de destination injoignable").
* **Analyse** : 
  1. Le pare-feu Windows Defender du serveur bloquait les requêtes ICMP (Ping) par défaut.
  2. **Erreur critique** : Le client cherchait le serveur DNS à l'adresse `192.168.4.90` (adresse du tutoriel), alors que le serveur `SRV-1` avait été configuré avec l'adresse `192.168.4.10`.
* **Solution** : 
  1. Ouverture du pare-feu sur le serveur via PowerShell : `New-NetFirewallRule -DisplayName "Allow ICMPv4 Echo" -Protocol ICMPv4 -IcmpType 8 -Direction Inbound -Action Allow`.
  2. Alignement des adresses : Modification de la carte réseau du client pour pointer le DNS vers la vraie IP du serveur (`192.168.4.10`).
  3. Vidage du cache DNS local sur le client : `ipconfig /flushdns` (force Windows à oublier les mauvaises réponses DNS mises en cache).
* **Résultat** : Le Ping fonctionne, le DNS est résolu et le client est prêt pour la jonction au domaine.

## Problème 4 : Incohérence du nom de domaine
* **Symptôme** : Le tutoriel indique `intra.local`, mais la configuration réelle du serveur affiche `entreprise.local`.
* **Solution** : Prise en compte de l'environnement réel. Les commandes de jonction utiliseront le nom de domaine `entreprise.local` et le compte `entreprise\Administrateur`.

---

## 💡 Note d'architecture : Jonction manuelle vs Automatisation
* **Constat** : La jonction manuelle via l'interface graphique (GUI) est utile pour l'apprentissage, mais n'est pas scalable pour une entreprise.
* **Pratique en production** : L'intégration des postes clients se fait massivement via :
  1. **Scripts PowerShell** (ex: `Add-Computer` en boucle).
  2. **GPO (Group Policy Objects)** pour déployer la configuration.
  3. **Outils de déploiement** (MDM / Intune / SCCM) pour un provisionnement "Zero Touch".
