# Base de données "Tifosi" 🍕

Base de données MySQL pour **Le Tifosi**, restaurant de Street-Food italien.

## 📋 Description

Base de données relationnelle permettant de gérer les focaccias, ingrédients,
boissons, marques, menus et les clients du restaurant.

## 🗂️ Contenu du dépôt

| Fichier | Description |
|---------|-------------|
| `01_creation_tifosi.sql` | Création de la base, de l'utilisateur admin et des 12 tables |
| `02_insertion_donnees.sql` | Insertion des données de test |
| `backup_tifosi.sql` | Sauvegarde complète (structure + données) |

## 🛠️ Technologies

- MySQL
- PhpMyAdmin / WAMP

## 👤 Utilisateur administrateur

- **Login :** `tifosi`
- **Mot de passe :** `tifosi123`
- **Droits :** tous les privilèges sur la base `tifosi`

## 🚀 Installation

1. Importer `01_creation_tifosi.sql` dans PhpMyAdmin (crée la base et les tables)
2. Importer `02_insertion_donnees.sql` (remplit la base avec les données de test)

## 🧩 Modèle de données

### Tables principales
- `client` — les clients du restaurant
- `focaccia` — les focaccias (plat principal)
- `ingredient` — les ingrédients
- `marque` — les marques de boissons
- `boisson` — les boissons
- `menu` — les formules (focaccia + boisson)

### Tables de liaison
- `achete` — client ↔ focaccia
- `comprend` — focaccia ↔ ingredient
- `est_constitue` — menu ↔ focaccia
- `contient` — menu ↔ boisson
- `appartient` — boisson ↔ marque
- `paye` — client ↔ menu
