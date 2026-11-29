-- Exercice 1 : afficher tous les mangas avec leur numéro, leur titre,
-- leur prix de base et leur année, triés par titre.
SELECT num_manga, titre, prix_base, annee
FROM mangas
ORDER BY titre;
