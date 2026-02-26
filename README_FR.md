# qb-phonecompany

> Une ressource de job Compagnie de Téléphone complète pour les serveurs **QBCore**, utilisant **lb-phone**, **ox_lib**, **ox_target** et **ox_inventory**.

---

## C'est quoi exactement ?

**qb-phonecompany** transforme le concept roleplay classique d'une boutique de téléphones en un vrai job fonctionnel avec hiérarchie de grades sur votre serveur QBCore. Les employés interagissent directement avec les téléphones des clients via les **exports serveur de lb-phone**, ce qui signifie que chaque action (activer un téléphone, effacer les données, enquêter sur un compte) a un effet réel sur le système téléphonique — pas juste une animation cosmétique.

La ressource est entièrement construite sur la **stack ox** (ox_lib, ox_target, ox_inventory) pour une interface moderne et soignée, et est livrée avec une **localisation complète en anglais et en français** — prête à être publiée et partagée.

---

## Fonctionnement — Fonctionnalité par fonctionnalité

### ✅ Activation de téléphone  *(Grade 0+)*
Un client arrive pour faire configurer son nouveau téléphone. L'employé ouvre le formulaire d'activation, entre le numéro et le nom du client, et le script :
- Vérifie que le téléphone est en ligne, joignable, non en mode avion et non déchargé
- Ajoute automatiquement l'employé comme **contact enregistré sur le téléphone du client**
- Envoie au client un **SMS de bienvenue** depuis le propre numéro de l'employé
- Débite des **frais d'activation** configurables directement en cash du client et enregistre une transaction dans le portefeuille des deux téléphones

### 🔧 Réinitialisation usine  *(Grade 1+)*
Utilisée quand le téléphone d'un client est corrompu, volé ou revendu. L'employé saisit le numéro de téléphone et une raison, confirme via une boîte de dialogue, et le script appelle `lb-phone:FactoryReset` pour **effacer complètement le téléphone** — contacts, messages, comptes d'applications, tout. Le client (s'il est en ligne) reçoit une notification en jeu indiquant que son téléphone a été réinitialisé par un technicien.

### 🔑 Suppression du code PIN  *(Grade 1+)*
Si un client a oublié son code PIN, un Technicien Senior peut entrer son numéro de téléphone et appeler `lb-phone:ResetSecurity` pour retirer le verrou. Rapide, journalisé, et limité par grade pour que tous les employés ne puissent pas le faire.

### 🔍 Enquête sur un compte  *(Grade 2+)*
Conçu pour les scénarios d'enquête en roleplay (ou simplement pour la gestion interne). Un Investigateur saisit un numéro de téléphone et sélectionne une application (InstaPic, Birdy, Trendy, DarkChat ou Mail). Le script utilise `lb-phone:GetSocialMediaUsername` et `lb-phone:IsVerified` pour retourner le nom d'utilisateur et le statut de certification, affichés dans une boîte de dialogue ox_lib.

### ✅ Basculer le badge certifié  *(Grade 2+)*
Les Investigateurs peuvent accorder ou révoquer le badge certifié sur **InstaPic, Birdy et Trendy**. La recherche peut se faire par numéro de téléphone (nom d'utilisateur résolu automatiquement) ou en saisissant directement un nom d'utilisateur. Le sélecteur affiche l'état actuel de certification et désactive le bouton non applicable — impossible d'accorder un badge déjà accordé.

### 📢 Diffusion Compagnie  *(Grade 3+)*
Les managers peuvent envoyer une notification push à tous les joueurs en ligne via n'importe quelle application configurée (ex. Paramètres, Mail). Utilise `lb-phone:NotifyEveryone` — le message apparaît comme une vraie notification téléphonique pour chaque joueur.

### 🚨 Alerte d'urgence  *(Grade 3+)*
Un cran au-dessus de la diffusion classique. Utilise `lb-phone:EmergencyNotification` sur chaque joueur en ligne pour afficher la **bannière d'urgence rouge** sur leur écran de téléphone. Les managers peuvent choisir l'icône d'alerte (⚠️ Avertissement ou 🚨 Danger), définir un titre et un message.

---

## Comment les employés accèdent aux fonctionnalités

Il y a **quatre façons** d'ouvrir les menus du job, chacune n'affichant que les options autorisées par le grade de l'employé :

1. **ox_target** — S'approcher du laptop au bureau et appuyer sur la touche d'interaction
2. **Menu radial** — Un sous-menu "Compagnie de Téléphone" apparaît automatiquement dans le menu radial `ox_lib` quand le joueur est en service
3. **Commandes** — Chaque fonctionnalité possède sa propre commande de tchat pour un accès rapide (voir la section Commandes ci-dessous)
4. **Raccourci clavier** — Par défaut **F6** ouvre le terminal complet, reconfigurable dans les paramètres de touches GTA V

---

## Dépendances

| Ressource | Version | Requis |
|---|---|---|
| [qb-core](https://github.com/qbcore-framework/qb-core) | latest | ✅ |
| [lb-phone](https://lbphone.com) | latest | ✅ |
| [ox_lib](https://github.com/overextended/ox_lib) | ≥ 3.0 | ✅ |
| [ox_target](https://github.com/overextended/ox_target) | latest | ✅ |
| [ox_inventory](https://github.com/overextended/ox_inventory) | latest | ✅ |
| [oxmysql](https://github.com/overextended/oxmysql) | latest | ✅ |

---

## Installation

1. Déposez `qb-phonecompany` dans votre dossier `resources/`.
2. Ajoutez `ensure qb-phonecompany` dans `server.cfg` **après** `qb-core`, `lb-phone`, `ox_lib`, `ox_target` et `ox_inventory`.
3. Ajoutez le job `phonecompany` dans votre base de données ou dans `qb-core/shared/jobs.lua` :
4. Installez le Digital Den de Morero (Gratuit) : https://forum.cfx.re/t/mlo-digital-den-map/5321588

```lua
['phonecompany'] = {
    label = 'Compagnie de Téléphone',
    defaultDuty = true,
    offDutyPay  = false,
    grades = {
        ['0'] = { name = 'Technicien',          payment = 80  },
        ['1'] = { name = 'Technicien Senior',    payment = 120 },
        ['2'] = { name = 'Investigateur',        payment = 160 },
        ['3'] = { name = 'Manager',              payment = 220 },
    },
},
```

5. Définissez `Config.WorkLocation` dans `shared/config.lua` à la position de votre bureau.
6. Redémarrez la ressource.

---

## Fonctionnalités

| Fonctionnalité | Grade | Description |
|---|---|---|
| ✅ Activation téléphone | 0+ | Configurer un téléphone, ajouter contact employé, SMS bienvenue, frais |
| 🔧 Réinitialisation usine | 1+ | Effacer toutes les données d'un téléphone (avec confirmation) |
| 🔑 Supprimer PIN | 1+ | Retirer le code PIN d'un téléphone |
| 🔍 Enquête | 2+ | Rechercher username + statut certifié par numéro de téléphone |
| ✅ Basculer Certifié | 2+ | Accorder ou révoquer le badge certifié sur InstaPic / Birdy / Trendy |
| 📢 Diffusion | 3+ | Envoyer une notification à tous les joueurs en ligne |
| 🚨 Alerte d'urgence | 3+ | Envoyer une bannière d'alerte à tous les joueurs en ligne |

---

## Méthodes d'accès

### ox_target
Cliquez sur le laptop au `Config.WorkLocation`.

### Menu radial
La ressource ajoute automatiquement un sous-menu **Compagnie de Téléphone** dans le menu radial `ox_lib` quand le joueur est en service. Seules les options accessibles selon le grade du joueur sont affichées.

### Commandes
| Commande | Grade | Description |
|---|---|---|
| `/pcterminal` | tout employé | Ouvre le menu terminal complet |
| `/pcactivate` | 0+ | Dialogue d'activation rapide |
| `/pcreset` | 1+ | Menu réparation/réinitialisation rapide |
| `/pcinvestigate` | 2+ | Dialogue d'enquête rapide |
| `/pcverify` | 2+ | Menu basculer certifié |
| `/pcbroadcast` | 3+ | Envoyer une diffusion |
| `/pcemergency` | 3+ | Envoyer une alerte d'urgence |
| `/pcduty` | tout employé | Activer/désactiver le service |

### Raccourci clavier
Par défaut : **F6** — ouvre le menu terminal quand en service. Reconfigurable dans les paramètres de touches GTA V.

---

## Configuration

```lua
Config.JobName        -- Nom du job QBCore  (défaut : 'phonecompany')
Config.PhoneItem      -- Nom de l'item téléphone dans ox_inventory
Config.Grades         -- Grade minimum requis par fonctionnalité
Config.WorkLocation   -- vector4 de la position du bureau
Config.ActivationFee  -- Frais d'activation en cash (0 = gratuit)
Config.SocialApps     -- Apps affichées dans les menus enquête / certifié
Config.NotifyApps     -- Apps disponibles pour la diffusion standard
Config.LogMode        -- 'print' | 'discord' | 'both'
Config.DiscordWebhook -- URL du webhook Discord (si LogMode inclut 'discord')
Config.Locale         -- Langue : 'en' ou 'fr' (ou ajoutez la vôtre)
```

---

## Localisation

Toutes les chaînes de texte se trouvent dans `locales/en.lua` et `locales/fr.lua`.  
Pour ajouter une nouvelle langue :
1. Copiez `locales/en.lua` vers `locales/xx.lua`
2. Traduisez chaque valeur
3. Définissez `Config.Locale = 'xx'`

Les pull requests pour des traductions supplémentaires sont les bienvenues !

---

## Journalisation

Toutes les actions des employés sont journalisées avec le nom du joueur et ses identifiants.

- **Console uniquement** (défaut) : `Config.LogMode = 'print'`
- **Discord uniquement** : `Config.LogMode = 'discord'` + remplissez `Config.DiscordWebhook`
- **Les deux** : `Config.LogMode = 'both'`

---

## Licence

MIT — libre d'utilisation, de modification et de distribution.