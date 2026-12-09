# 🚑 Journal de Dépannage (Troubleshooting)

## Problème 1 : Impossible de modifier le réseau NAT sur Mac
* **Contexte** : L'interface graphique de VMware Fusion sur macOS ne permet pas de changer le sous-réseau (VMnet8) via les préférences.
* **Solution** : J'ai modifié manuellement le fichier de configuration de VMware fusion via le Terminal pour pouvoir choisir le réseau virtuel de mon choix, ce qui n'était pas possible depuis l'hyperviseur VMware mais uniquement en ligne de commande.
* **Commande** : `sudo nano "/Library/Preferences/VMware Fusion/networking"`
* **Modification** : `answer VNET_8_HOSTONLY_SUBNET 192.168.4.0`
* **Résultat** : Le réseau virtuel utilise bien le sous-réseau `192.168.4.0/24`.

## Problème 2 : Différence d'environnement (Passerelle NAT sur Mac vs Windows)
* **Contexte** : Le tutoriel original (sur VMware Workstation Windows) configure la passerelle sur `192.168.4.254`. 
* **Observation** : Sur macOS (VMware Fusion), la passerelle NAT par défaut créée par l'hyperviseur est `192.168.4.2`. 
* **Solution** : Si le serveur Windows cherche la passerelle à `.254`, il n'a pas accès à Internet. J'ai donc adapter la configuration IP du serveur pour pointer vers la vraie passerelle de l'hyperviseur de mon cas de figure sur mac (`.2`). 
* **Résultat** : L'accès Internet est fonctionnel et l'architecture réseau est comprise, aucun paquet n'est envoyé dans le vide.

## Problème 3 : Erreur DNS et inadéquation des adresses IP (Client / Serveur)
* **Contexte** : Le client Windows 11 (CLI-01) n'a pas accès à Internet et affiche l'erreur `DNS_PROBE_FINISHED_BAD_CONFIG` dans Edge. Le `ping` vers le serveur échoue ("Hôte de destination injoignable").
* **Observation** : 
  1. Le pare-feu Windows Defender du serveur bloquait les requêtes Ping par défaut.
  2. **Erreur critique** : Le client cherchait le serveur DNS à l'adresse `192.168.4.90` (adresse du tutoriel), alors que le serveur `SRV-1` avait été configuré avec l'adresse `192.168.4.10`.
* **Solution** : 
  1. J'ai ouvert le pare-feu sur le serveur via PowerShell pour que le ping fonctionne : `New-NetFirewallRule -DisplayName "Allow ICMPv4 Echo" -Protocol ICMPv4 -IcmpType 8 -Direction Inbound -Action Allow`.
  2. Pour corriger le décalage d'adresses que j'avais par erreur renseigné, j'ai modifié la carte réseau du client pour pointer le DNS vers la vraie IP du serveur (`192.168.4.10`) et permettre une résolution correcte des noms de domaine.
  3. J'ai ensuite vidé le cache DNS local sur le client. Le cache est pratique pour fluidifier nos requettes, néanmois en cas d'erreur dans le routage il n'est pas mis a jour automatiquement suite à une modification, il faut obligatoirement le vider : `ipconfig /flushdns` (force Windows à oublier les mauvaises réponses DNS mises en cache).
* **Résultat** : Le Ping fonctionne, le DNS est résolu et le client est prêt pour la jonction au domaine.

## Problème 4 : Échec de la jonction au domaine via PowerShell (Accès refusé)
* **Contexte** : La commande `Add-Computer` renvoie une erreur "Accès refusé", même après vérification des droits et de l'absence de conflit de nom(compte administrateur déja utilisé).
* **Solution** : Comme je ne pouvais pas m'assurer de si il s'agissait d'un problème de syntaxe, j'ai contourné via l'interface graphique (`sysdm.cpl`). La jonction s'est effectuée avec succès, prouvant que le réseau et l'authentification étaient fonctionnels.
* **Explication** : Probablement une faute de frappe invisible (caractère, majuscule) dans la commande PowerShell, ou un problème de mapping clavier. L'interface graphique a permis de valider la manipulation.

---
