
<?php
// Crée la base MySQL et quelques données
// php database/init.php

$pdo = new PDO(
    'mysql:host=localhost;dbname=Delivery;charset=utf8mb4',
    'root',
    'root'
);

$pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

// Supprimer la table si elle existe
$pdo->exec('DROP TABLE IF EXISTS etudiant');

// Créer la table
$pdo->exec('
    CREATE TABLE etudiant (
        id INT PRIMARY KEY AUTO_INCREMENT,
        nom VARCHAR(100) NOT NULL,
        prenom VARCHAR(100) NOT NULL,
        email VARCHAR(150) NOT NULL,
        promo VARCHAR(50) NOT NULL
    )
');

// Préparer l'insertion
$st = $pdo->prepare(
    'INSERT INTO etudiant (nom, prenom, email, promo)
     VALUES (?, ?, ?, ?)'
);

// Insérer les données
foreach ([
    ['Rakoto', 'Andry', 'andry@example.mg', 'Promo 6'],
    ['Rabe', 'Mialy', 'mialy@example.mg', 'Promo 6'],
    ['Randria', 'Tiana', 'tiana@example.mg', 'Promo 5'],
    ['Razafy', 'Hery', 'hery@example.mg', 'Promo 6'],
] as $row) {
    $st->execute($row);
}

echo "Base MySQL créée avec succès !";
