# Aide-mémoire — SQL et outillage

## Commandes de l'outillage

### `docker compose up -d --wait`
Démarre les services décrits dans `compose.yaml` en arrière-plan (`-d`,
*detached*). `--wait` attend que chaque service soit sain (`healthy`) avant de
rendre la main. À lancer au début de chaque séance de travail.

### `docker compose ps`
Liste les services du projet, leur état et leurs ports. La colonne `STATUS`
indique `healthy` quand le `healthcheck` réussit. Un port affiché sans flèche
(`3306/tcp`) n'est joignable que depuis le réseau interne de Docker.

### `docker compose config --quiet`
Vérifie la syntaxe de `compose.yaml` et la présence des variables
obligatoires, sans rien démarrer. Aucun message signifie : fichier valide.

### `docker compose exec -T <service> <commande>`
Exécute une commande dans un conteneur déjà démarré. `-T` désactive le
pseudo-terminal, indispensable pour lui envoyer un fichier par `<`.

### `docker compose down` / `docker compose down -v`
Arrête et supprime les conteneurs. Sans `-v`, le volume `db-data` est conservé
et la base retrouvée au prochain démarrage ; avec `-v`, tout est effacé.

### `./scripts/run-sql.sh <fichier.sql> [base]`
Envoie un fichier SQL au client `mysql` du conteneur, en `utf8mb4`.
Le second argument sélectionne la base (équivalent d'un `USE`). Le script DDL
s'en passe car il contient son propre `USE tp_manga`.

### `git config core.hooksPath .githooks`
Indique à Git où chercher les hooks. Le réglage est local au clone : à refaire
après chaque `git clone`.

### `git commit --allow-empty -m "..."`
Crée un commit sans aucun fichier. Sert à donner un premier commit à une
branche encore vide.

### `git switch -c <branche> <départ>`
Crée une branche à partir de `<départ>` et s'y place.

### `git merge --ff-only <branche>`
Intègre `<branche>` dans la branche courante uniquement par avance rapide
(*fast-forward*) : l'étiquette de la branche courante avance jusqu'au dernier
commit, sans commit de fusion et sans changer les identifiants. Échoue si les
deux branches ont divergé, au lieu de fusionner en silence.

### `git merge-base --is-ancestor <commit> <branche>`
Réussit (code retour 0) si `<commit>` fait partie de l'historique de
`<branche>`. À lancer avant de supprimer une branche pour prouver que rien ne
sera perdu.

### `git branch -d <branche>` / `git branch -D <branche>`
Supprime une branche locale. `-d` refuse si la branche contient des commits
absents de sa copie distante ou de la branche courante ; `-D` force. Réserver
`-D` au cas où `merge-base --is-ancestor` a confirmé que tout est conservé.

### `.git/info/exclude`
Même syntaxe que `.gitignore`, mais propre au clone et jamais versionné. Pour
ignorer un fichier local sans modifier le `.gitignore` partagé.

## Fonctions natives

### `COUNT(*)`
Compte les lignes d'un résultat, valeurs `NULL` comprises.
`SELECT COUNT(*) AS nb_clients FROM clients;` renvoie 12. `COUNT(colonne)`,
lui, ignore les `NULL` de cette colonne.

## Tournures idiomatiques

### `DROP ... IF EXISTS` puis `CREATE`
Rend un script rejouable : il produit le même état qu'il soit lancé une fois ou
dix. Le DDL du TP supprime la base entière avant de la recréer.

### `USE <base>;`
Sélectionne la base sur laquelle portent les requêtes suivantes.

### `SHOW TABLES;`
Liste les tables de la base courante.

### `SHOW COLUMNS FROM <table>;`
Liste les colonnes d'une table avec leur type. À consulter avant d'écrire
une requête, pour reprendre les noms exacts plutôt que ceux de l'énoncé.

### `WHERE <condition>`
Ne garde que les lignes pour lesquelles la condition est vraie. Se place
après `FROM` et avant `ORDER BY`. Opérateurs de comparaison : `=`, `<>`
(différent), `<`, `<=`, `>`, `>=`.
`SELECT titre FROM mangas WHERE annee >= 2010;`

### `AS <alias>`
Renomme une colonne du résultat (`COUNT(*) AS nb_clients`) ou une table
(`FROM clients AS c`, souvent écrit `FROM clients c`).

## Pièges

### Casse des noms de tables
Sous Linux, MySQL distingue majuscules et minuscules dans les noms de tables
(`lower_case_table_names = 0`). L'énoncé écrit `Clients`, le DDL crée
`clients` : `SELECT * FROM Clients;` échoue avec
`ERROR 1146 (42S02): Table 'tp_manga.Clients' doesn't exist`.
Toujours écrire les noms en minuscules, comme dans le DDL.

### Jeu de caractères du client
Sans `--default-character-set=utf8mb4`, le client `mysql` du conteneur
travaille en `latin1` : `Chloé` s'affiche `Chlo�`. Au chargement d'un script,
c'est pire : les accents sont enregistrés corrompus dans la base.
`scripts/run-sql.sh` force `utf8mb4`.

### Texte affiché deux fois
En mode non interactif, `mysql` affiche le nom de chaque colonne au-dessus de
sa valeur. Un `SELECT 'Tables créées :';` sans alias prend ce texte comme nom
de colonne : la ligne sort donc deux fois. Un alias (`AS message`) l'évite.

### Nom de colonne tiré de l'énoncé
L'énoncé décrit les colonnes en français courant (« numéro », « année ») ;
la requête doit employer le nom défini dans le DDL (`num_manga`, `annee`).
Un nom inexistant provoque
`ERROR 1054 (42S22): Unknown column 'numero' in 'field list'`.
Vérifier avec `SHOW COLUMNS FROM <table>;`.

### « À partir de » : `>=`, pas `>`
« À partir de 2010 » inclut 2010 : `annee >= 2010`. Avec `annee > 2010`, le
tome 2 de *L’Attaque des Titans* (2010) disparaît et le résultat passe de 5 à
4 lignes.

### Majuscules : ce qui compte et ce qui ne compte pas
Mesuré sur le serveur MySQL 8.0 du projet :

| Élément | Sensible à la casse ? | Exemple |
| --- | --- | --- |
| Mots-clés (`SELECT`, `WHERE`…) | non | `select` = `SELECT` = `SeLeCt` |
| Noms de colonnes | non | `ANNEE` = `annee` |
| Noms de tables | **oui** (sous Linux) | `MANGAS` → `ERROR 1146` |
| Comparaison de textes | non (collation `_ci`) | `'naruto - tome 1'` trouve `Naruto - Tome 1` |

Écrire les mots-clés en majuscules est une convention de lisibilité : on
distingue d'un coup d'œil la structure de la requête des noms de la base.
