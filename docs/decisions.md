# Décisions

Une ligne par arbitrage : le choix retenu, l'alternative écartée, le motif.

| Choix | Alternative écartée | Motif |
| --- | --- | --- |
| Dépôt `holbertonschool-sql_warrior`, dossier `sql_manga`, fichiers `task_N.sql` | Nommage propre au projet (kebab-case, `sql/queries/`) | Emplacement imposé par l'énoncé : le correcteur automatique cherche ces chemins exacts. |
| Outillage commun (Docker, script, hook) à la racine, contenu du TP dans `sql_manga/` | Tout dans `sql_manga/` | Le dépôt regroupe des projets SQL par dossier ; le serveur MySQL et le hook valent pour tout le dépôt. |
| MySQL 8.0 dans Docker Compose | Installation Homebrew `mysql@8.0` ; `apt` dans une machine virtuelle | Version figée, rien d'installé dans macOS, base supprimée et recréée en deux commandes. |
| phpMyAdmin inclus | Ligne de commande seule | Contrôle visuel des tables et des résultats, proposé par l'énoncé. |
| MySQL sans port publié sur l'hôte | Publier le port 3306 | Tous les accès passent par `docker compose exec` ; aucun service exposé inutilement. |
| phpMyAdmin lié à `127.0.0.1` | Liaison par défaut sur toutes les interfaces | Interface inaccessible depuis le réseau local. |
| `healthcheck` `mysqladmin ping` sur `127.0.0.1`, `depends_on` en `service_healthy` | Attente à durée fixe | Le serveur temporaire d'initialisation n'écoute pas en TCP : l'état sain signale un serveur réellement prêt. |
| Script unique `scripts/run-sql.sh` | Commandes `docker compose exec` tapées à la main | Commande longue et sujette aux erreurs ; le mot de passe est lu dans le conteneur, jamais sur l'hôte. |
| `--default-character-set=utf8mb4` forcé côté client | Jeu de caractères par défaut du client | Le client du conteneur utilise `latin1` par défaut : accents corrompus à l'affichage et à l'insertion (constaté : `Chlo�`). |
| Noms des scripts fournis conservés | Renommage selon la convention du projet | Conformité avec l'énoncé et le rendu attendu. |
| Noms de tables en minuscules dans les requêtes | Casse de l'énoncé (`Clients`, `Factures`) | `lower_case_table_names` vaut 0 sous Linux : `Clients` et `clients` sont deux noms distincts. |
| `ROUND(..., 2)` sur les montants | Valeurs brutes | Lisibilité, préconisé par l'énoncé. |
| `SELECT` de contrôle avant tout `UPDATE` ou `DELETE` | Exécution directe | Délimiter les lignes touchées avant une modification sans retour arrière. |
| Hook versionné dans `.githooks/`, activé par `core.hooksPath` | Hook local dans `.git/hooks/` | Partagé avec le dépôt ; activation à refaire après chaque clone. |
| Branche unique `main`, commits directs, sans Pull Request ni intégration continue | Branches `dev` et par fonctionnalité, Pull Requests, protections GitHub | Projet scolaire au livrable unique, évalué par correcteur automatique : aucune recette séparée à alimenter. |
| Commit vide initial conservé sur `main` | Réécriture de l'historique pour le retirer | Une branche contenant ce commit est déjà publiée ; il n'a aucun effet sur le contenu. |
