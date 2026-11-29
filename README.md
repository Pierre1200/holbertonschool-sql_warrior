# SQL Warrior

Projets SQL du cursus, un dossier par projet, sur un serveur MySQL commun
lancé avec Docker Compose.

| Dossier | Projet |
| --- | --- |
| [`sql_manga/`](sql_manga/README.md) | TP SQL Manga : boutique de location de mangas |

## Pile technique

| Élément | Version | Rôle |
| --- | --- | --- |
| MySQL | 8.0 (image `mysql:8.0`, 8.0.46 constatée) | Serveur de base de données |
| phpMyAdmin | 5.2 (image `phpmyadmin:5.2`) | Consultation visuelle des tables |
| Docker Compose | v2 ou plus | Démarrage des deux services |
| `scripts/run-sql.sh` | — | Exécution d'un fichier SQL dans le conteneur |

## Structure

```
.
├── compose.yaml            services db (MySQL) et pma (phpMyAdmin)
├── .env.example            variables attendues, sans valeur
├── .githooks/pre-commit    refuse un commit contenant un secret
├── scripts/run-sql.sh      exécute un fichier SQL dans le conteneur
├── docs/
│   ├── decisions.md        arbitrages techniques
│   └── cheatsheet.md       aide-mémoire SQL et outillage
└── sql_manga/              TP SQL Manga
```

## Installation

Prérequis : Docker Desktop (Docker Engine et Docker Compose).

1. Activer le hook versionné (une fois par clone) :

   ```bash
   git config core.hooksPath .githooks
   ```

2. Créer le fichier d'environnement, puis y renseigner `MYSQL_ROOT_PASSWORD` :

   ```bash
   cp .env.example .env
   ```

   Une valeur aléatoire convient : `openssl rand -hex 24`.
   `PMA_PORT` est facultatif (8080 par défaut).

## Lancement

```bash
docker compose up -d --wait
```

`--wait` rend la main une fois MySQL prêt à recevoir des requêtes. Chaque
projet décrit ensuite le chargement de sa base dans son propre `README.md`.

## Commandes

Exécuter un fichier SQL, avec ou sans base sélectionnée :

```bash
./scripts/run-sql.sh <fichier.sql> [base]
```

Consulter les tables : <http://127.0.0.1:8080>, utilisateur `root`, mot de
passe défini dans `.env`.

Arrêter les services en conservant les données :

```bash
docker compose down
```

Tout supprimer, données comprises :

```bash
docker compose down -v
```
