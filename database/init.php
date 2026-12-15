
<?php
// Crée la base MySQL et quelques données
// php database/init.php

$pdo = new PDO(
    'mysql:host=127.0.0.1;dbname=Delivery;charset=utf8mb4',
    'root',
    ''
);

$pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

$pdo->exec("
    CREATE TABLE IF NOT EXISTS motos (
        id INT AUTO_INCREMENT PRIMARY KEY ,
        nom VARCHAR(100) NOT NULL,
        recette_minimum FLOAT
    )
");

$pdo->exec("
    CREATE TABLE IF NOT EXISTS livreurs (
        id INT AUTO_INCREMENT PRIMARY KEY,
        nom VARCHAR(100) NOT NULL
    )
");

$pdo->exec("
    CREATE TABLE IF NOT EXISTS depots (
        id INT AUTO_INCREMENT PRIMARY KEY,
        nom VARCHAR(100) NOT NULL
    )
");

$pdo->exec("
    CREATE TABLE IF NOT EXISTS zones (
        id INT AUTO_INCREMENT PRIMARY KEY,
        nom VARCHAR(100) NOT NULL
    )
");

$pdo->exec("
    CREATE TABLE IF NOT EXISTS distances (
        id        INT AUTO_INCREMENT PRIMARY KEY,
        depot_id  INT NOT NULL,
        zone_id   INT NOT NULL,
        distance  FLOAT NOT NULL, 
        CONSTRAINT fk_dist_depot FOREIGN KEY (depot_id) REFERENCES depots(id),
        CONSTRAINT fk_dist_zone  FOREIGN KEY (zone_id)  REFERENCES zones(id)
    )
");

$pdo->exec("
    CREATE TABLE IF NOT EXISTS tournees (
        id          INT AUTO_INCREMENT PRIMARY KEY,
        date_debut  DATETIME NOT NULL,
        date_fin    DATETIME,
        livreur_id  INT NOT NULL,
        moto_id     INT NOT NULL,
        recette     FLOAT,
        carburant   FLOAT,
        depot_id    INT NOT NULL,
        zone_id     INT NOT NULL,
        CONSTRAINT fk_tour_livreur FOREIGN KEY (livreur_id) REFERENCES livreurs(id),
        CONSTRAINT fk_tour_moto    FOREIGN KEY (moto_id)    REFERENCES motos(id),
        CONSTRAINT fk_tour_depot   FOREIGN KEY (depot_id)   REFERENCES depots(id),
        CONSTRAINT fk_tour_zone    FOREIGN KEY (zone_id)    REFERENCES zones(id),
        CONSTRAINT ck_tour_dates   CHECK (date_fin IS NULL OR date_fin >= date_debut)
    )
");

$pdo->exec("
    CREATE TABLE IF NOT EXISTS pannes_moto (
        id          INT AUTO_INCREMENT PRIMARY KEY,
        moto_id     INT NOT NULL,
        date_debut  DATETIME NOT NULL,
        date_fin    DATETIME,
        CONSTRAINT fk_panne_moto  FOREIGN KEY (moto_id) REFERENCES motos(id),
        CONSTRAINT ck_panne_dates CHECK (date_fin IS NULL OR date_fin >= date_debut)
    )
");


echo "Table MySQL créées avec succès !";
