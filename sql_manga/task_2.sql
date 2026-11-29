-- Exercice 2 : afficher le titre, l'année et le prix de base des mangas
-- sortis à partir de 2010, triés par année croissante.
select titre, annee, prix_base
from mangas
where annee >= 2010
order by annee;
