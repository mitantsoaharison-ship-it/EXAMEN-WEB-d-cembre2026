
<?php
// Crée la base MySQL et quelques données
// php database/init.php

$pdo = new PDO(
    'mysql:host=localhost;dbname=Delivery;charset=utf8mb4',
    'root',
    'root'
);

$pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

echo "Base MySQL créée avec succès !";
