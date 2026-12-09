<div align="center">

<img src="coonvad_logo.jpg" alt="Coonvad VPN" width="120" />

# Coonvad VPN

**Une interface légère et soignée pour le client Mullvad VPN.**

![Python](https://img.shields.io/badge/Python-3.8%2B-3776AB?logo=python&logoColor=white)
![Plateforme](https://img.shields.io/badge/Windows-0078D6?logo=windows&logoColor=white)
![UI](https://img.shields.io/badge/UI-CustomTkinter-D52B1E)
![Statut](https://img.shields.io/badge/statut-en%20d%C3%A9veloppement-orange)

<img src="https://github.com/user-attachments/assets/4fbeb579-65f5-49c5-b029-f397b36a4a48" alt="Aperçu de Coonvad VPN" width="318" />

</div>

---

## À propos

**Coonvad VPN** est une interface graphique alternative, inspirée de Mullvad VPN, qui pilote le client officiel via sa ligne de commande (`mullvad.exe`). Elle ne réimplémente aucun protocole : le chiffrement, le routage et la protection de la vie privée restent assurés par Mullvad.

> [!NOTE]
> Projet indépendant et non officiel. Il n'est ni affilié à Mullvad VPN AB ni approuvé par elle.

## Fonctionnalités

- **Connexion en un clic**, avec une barre d'état qui change de couleur selon l'état du VPN
- **Carte du monde** montrant la localisation du serveur
- **Choix du pays et de la ville** de sortie
- **Multihop** et **DAITA**
- **Split tunneling** : choisir les applications qui contournent le VPN
- **Gestion du compte** : numéro de compte, temps restant, appareils connectés, bons de recharge
- **Icône dans la zone de notification** : le VPN reste actif en arrière-plan
- **Lancement au démarrage de Windows** (optionnel)
- **Accès à l'API** et page d'assistance intégrés
- Interface 100 % en français, adaptée aux écrans à mise à l'échelle (DPI)

## Prérequis

| Élément | Détail |
| --- | --- |
| Système | Windows 10 / 11 |
| Python | 3.8 ou plus récent ([télécharger](https://www.python.org/downloads/)), avec l'option **Add Python to PATH** cochée |
| Mullvad VPN | Client officiel installé ([télécharger](https://mullvad.net/fr/download/vpn)) |
| Compte Mullvad | [Créer un compte](https://mullvad.net/fr/account/create) |

Les dépendances Python sont `customtkinter`, `pillow` et `pystray`.

## Installation

### Méthode rapide

1. Télécharge ou clone le dépôt :
   ```bash
   git clone https://github.com/<ton-pseudo>/Coonvad.git
   cd Coonvad
   ```
2. Double-clique sur **`install.bat`**. Il installe les dépendances et lance l'application.

### Méthode manuelle

```bash
pip install customtkinter pillow pystray
python coonvad.py
```

## Utilisation

1. Lance `coonvad.py` (ou `install.bat`).
2. Saisis ton numéro de compte Mullvad (16 chiffres) ou crée un nouveau compte depuis l'écran de connexion.
3. Choisis un emplacement, puis clique sur **Connexion**.

Si le client Mullvad n'est pas trouvé automatiquement, l'application te propose de sélectionner `mullvad.exe` manuellement (en général `C:\Program Files\Mullvad VPN\resources\mullvad.exe`).

Pour lancer l'application directement en arrière-plan, utilise l'option `--background` :

```bash
pythonw coonvad.py --background
```

## Configuration

Les préférences sont enregistrées dans `%APPDATA%\Coonvad\config.json`. Elles se règlent depuis **Paramètres › Paramètres d'interface utilisateur** :

| Option | Description |
| --- | --- |
| Réduire dans la zone de notification | La fermeture de la fenêtre laisse l'application active en arrière-plan |
| Page de connexion à chaque lancement | Déconnecte le compte à chaque démarrage |
| Lancer au démarrage de Windows | Démarre l'application avec la session, en arrière-plan |

## Structure du projet

```text
Coonvad/
├── coonvad.py          # Application (interface + logique)
├── coonvad_logo.jpg    # Logo
├── world.geo.json      # Données de la carte du monde
├── fonts/              # Police Open Sans (Regular, SemiBold, Bold)
├── install.bat         # Installation des dépendances et lancement
└── README.md
```

## Dépannage

<details>
<summary><b>« Python introuvable » au lancement de <code>install.bat</code></b></summary>

Réinstalle Python en cochant **Add Python to PATH**, puis relance le script.
</details>

<details>
<summary><b>L'application demande de choisir <code>mullvad.exe</code></b></summary>

Le client Mullvad n'est pas détecté. Vérifie qu'il est installé, ou indique son emplacement avec le bouton « Choisir mullvad.exe ».
</details>

<details>
<summary><b>Pas d'icône dans la zone de notification</b></summary>

Installe `pystray` : `pip install pystray`.
</details>

<details>
<summary><b>« Votre compte a expiré »</b></summary>

Ajoute du temps depuis la page **Compte** de l'application ou sur le site de Mullvad.
</details>

## Feuille de route

- [ ] Version `.exe` autonome (PyInstaller)
- [ ] Prise en charge de Linux et macOS
- [ ] Thème sombre
- [ ] Traductions supplémentaires

## Contribuer

Les contributions sont les bienvenues.

1. Fork le dépôt
2. Crée une branche : `git checkout -b feature/ma-fonctionnalite`
3. Commit : `git commit -m "Ajoute ma fonctionnalité"`
4. Push : `git push origin feature/ma-fonctionnalite`
5. Ouvre une Pull Request

Pour un bug, ouvre une *issue* en précisant ta version de Windows, ta version de Python et les étapes pour le reproduire.

## Avertissement et licence

Ce projet est un habillage non officiel inspiré de Mullvad VPN. Les marques et les droits du code d'origine appartiennent à leurs propriétaires respectifs. Il est fourni « tel quel », sans garantie.

La police [Open Sans](https://fonts.google.com/specimen/Open+Sans) est distribuée sous licence SIL Open Font License.

> Ajoute un fichier `LICENSE` à la racine du dépôt pour préciser la licence du code (par exemple MIT).
