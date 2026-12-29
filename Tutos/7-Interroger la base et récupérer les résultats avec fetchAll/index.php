
<?php

// Connexion à la base de données
require_once '../6-Initialiser une connexion sécurisée avec PDO/db.php';

// 1. Récupérer les articles avec leurs catégories
$sql = "
    SELECT a.*, 
           c.libelle AS categorie_libelle, 
           c.couleur AS categorie_couleur
    FROM articles a
    JOIN categories c ON a.categorie_id = c.id
    ORDER BY a.date_creation DESC
    LIMIT 6
";

$stmt = $pdo->query($sql);
$articles = $stmt->fetchAll();

// 2. Récupérer toutes les catégories
$stmtCategories = $pdo->query(
    "SELECT * FROM categories ORDER BY libelle ASC"
);

$categories = $stmtCategories->fetchAll();

// 3. Vérifier les résultats
var_dump($articles);
var_dump($categories);

?>
