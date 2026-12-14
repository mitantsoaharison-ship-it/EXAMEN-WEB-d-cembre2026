<?php
ini_set('display_errors', 1);
ini_set('display_startup_errors', 1);
error_reporting(E_ALL);

require __DIR__ . '/../vendor/autoload.php';

$config = require __DIR__ . '/../app/config/config.php';

session_start();
try {

    $config_db = $config['database'];

    $pdo = new PDO(
        "mysql:host={$config_db['host']};dbname={$config_db['dbname']};charset=utf8mb4",
        $config_db['user'],
        $config_db['password']
    );

    Flight::set('db', $pdo);

    echo "Connexion réussie !";

} catch (PDOException $e) {

    die("Erreur de connexion : " . $e->getMessage());

}
// Flight::set('flight.views.path', $config['views_path']);

require __DIR__ . '/../app/config/routes.php';

Flight::start();
