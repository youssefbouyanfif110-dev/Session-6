
USE blog_n1;

-- 1. Tester une jointure simple
SELECT articles.titre, categories.libelle, categories.couleur
FROM articles
JOIN categories ON articles.categorie_id = categories.id;

-- 2. Utiliser les alias des tables et des colonnes
SELECT
    a.*,
    c.libelle AS categorie_libelle,
    c.couleur AS categorie_couleur
FROM articles a
JOIN categories c ON a.categorie_id = c.id;

-- 3. Ajouter le tri et la limitation
SELECT
    a.*,
    c.libelle AS categorie_libelle,
    c.couleur AS categorie_couleur
FROM articles a
JOIN categories c ON a.categorie_id = c.id
ORDER BY a.date_creation DESC
LIMIT 6;