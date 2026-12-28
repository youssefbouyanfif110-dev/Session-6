
USE blog_n1;

-- 1
SELECT * FROM articles;

-- 2
SELECT id, titre, date_creation, image, categorie_id
FROM articles;

-- 3
SELECT id, titre, date_creation
FROM articles
ORDER BY date_creation DESC;

-- 4
SELECT id, titre, date_creation
FROM articles
ORDER BY date_creation DESC
LIMIT 6;