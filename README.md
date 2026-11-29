# TP SQL Manga

Base de données d'une boutique de location de mangas : clients, factures,
mangas, mangakas, genres et types de location. Le projet crée la base
`tp_manga`, la peuple avec un jeu de données de test, puis l'exploite par des
requêtes de sélection, d'agrégation, de jointure, d'analyse croisée
(`CASE WHEN`) et de mise à jour (`INSERT`, `UPDATE`, `DELETE`).

## Pile technique

| Élément | Version | Rôle |
| --- | --- | --- |
| MySQL | 8.0 (image `mysql:8.0`, 8.0.46 constatée) | Serveur de base de données |
| phpMyAdmin | 5.2 (image `phpmyadmin:5.2`) | Consultation visuelle des tables |
| Docker Compose | v2 ou plus | Démarrage des deux services |
| `scripts/run-sql.sh` | — | Exécution d'un fichier SQL dans le conteneur |

## Contraintes du TP

- MySQL 8.0.
- Les scripts fournis `sql/TP_SQL_Manga_DDL.sql` et
  `sql/TP_SQL_Manga_dump_data.sql` gardent leur nom et leur contenu d'origine.
- Ordre d'exécution : la structure (DDL), puis les données.

## Structure

```
.
├── compose.yaml                     services db (MySQL) et pma (phpMyAdmin)
├── .env.example                     variables attendues, sans valeur
├── .githooks/pre-commit             refuse un commit contenant un secret
├── scripts/run-sql.sh               exécute un fichier SQL dans le conteneur
├── sql/
│   ├── TP_SQL_Manga_DDL.sql         création de la base et des tables
│   ├── TP_SQL_Manga_dump_data.sql   jeu de données de test
│   └── queries/                     un fichier par exercice
└── docs/
    ├── decisions.md                 arbitrages techniques
    └── cheatsheet.md                aide-mémoire SQL et outillage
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

`--wait` rend la main une fois MySQL prêt à recevoir des requêtes.

## Commandes

Remettre la base à zéro (structure, puis données) :

```bash
./scripts/run-sql.sh sql/TP_SQL_Manga_DDL.sql
./scripts/run-sql.sh sql/TP_SQL_Manga_dump_data.sql tp_manga
```

Exécuter un exercice :

```bash
./scripts/run-sql.sh sql/queries/<fichier>.sql tp_manga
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

## Vérification

Après la remise à zéro, la sortie attendue est :

- script DDL : les 7 tables (`clients`, `factures`, `genres_manga`,
  `mangakas`, `mangas`, `table_location`, `types_location`) puis
  « ✔️ Script exécuté avec succès » ;
- script de données : `nb_clients` 12, `nb_mangas` 24, `nb_locations` 25.

Chaque fichier d'exercice se termine par une requête de contrôle de son
résultat. Une requête `UPDATE` ou `DELETE` est précédée du `SELECT` qui
délimite les lignes touchées ; la remise à zéro restaure l'état initial.
