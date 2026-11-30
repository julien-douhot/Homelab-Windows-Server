# 🚑 Journal de Dépannage (Troubleshooting)

## Problème 1 : Impossible de modifier le réseau NAT sur Mac
* **Symptôme :** L'interface graphique de VMware Fusion sur macOS ne permet pas de changer le sous-réseau (VMnet8) via les préférences.
* **Solution :** Modification manuelle du fichier de configuration via le Terminal.
* **Commande :** `sudo nano "/Library/Preferences/VMware Fusion/networking"`
* **Modification :** `answer VNET_8_HOSTONLY_SUBNET 192.168.4.0`
* **Résultat :** Le réseau virtuel utilise bien le sous-réseau `192.168.4.0/24`.

## Problème 2 : Différence d'environnement(Passerelle NAT sur Mac vs Windows)
Contexte : Le tutoriel original (sur VMware Workstation Windows) configure la passerelle sur 192.168.4.254.
Observation : Sur macOS (VMware Fusion), la passerelle NAT par défaut créée par l'hyperviseur est 192.168.4.2.
Compréhension : Si le serveur Windows cherche la passerelle à .254, il n'a pas accès à Internet. Il faut donc adapter la configuration IP du serveur pour pointer vers la vraie passerelle de l'hyperviseur (.2).
Résultat : L'accès Internet est fonctionnel et l'architecture réseau est comprise.
