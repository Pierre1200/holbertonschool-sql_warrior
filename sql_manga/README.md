# TP SQL Manga

Base de données d'une boutique de location de mangas : clients, factures,
mangas, mangakas, genres et types de location. Le TP crée la base `tp_manga`,
la peuple avec un jeu de données de test, puis l'exploite par des requêtes de
sélection, d'agrégation, de jointure, d'analyse croisée (`CASE WHEN`) et de
mise à jour (`INSERT`, `UPDATE`, `DELETE`).

## Contraintes

- MySQL 8.0.
- Les scripts fournis `TP_SQL_Manga_DDL.sql` et `TP_SQL_Manga_dump_data.sql`
  gardent leur nom et leur contenu d'origine.
- Une réponse par fichier `task_N.sql`, dans ce dossier.

## Mise en place de la base

Depuis la racine du dépôt, services démarrés (voir le
[`README.md` racine](../README.md)) :

```bash
./scripts/run-sql.sh sql_manga/TP_SQL_Manga_DDL.sql
./scripts/run-sql.sh sql_manga/TP_SQL_Manga_dump_data.sql tp_manga
```

Sortie attendue :

- script DDL : les 7 tables (`clients`, `factures`, `genres_manga`,
  `mangakas`, `mangas`, `table_location`, `types_location`) puis
  « ✔️ Script exécuté avec succès » ;
- script de données : `nb_clients` 12, `nb_mangas` 24, `nb_locations` 25.

Ces deux commandes remettent aussi la base dans son état initial après une
tâche de mise à jour.

## Exécuter une tâche

```bash
./scripts/run-sql.sh sql_manga/task_1.sql tp_manga
```

## Tâches

| Fichier | Objet |
| --- | --- |
| `task_1.sql` | Mangas (numéro, titre, prix de base, année) triés par titre |
| `task_2.sql` | Mangas sortis à partir de 2010 (titre, année, prix de base) triés par année |
