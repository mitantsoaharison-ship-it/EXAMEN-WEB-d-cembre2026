<?php
$pdo = Flight::db();

$pdo->exec('DROP TABLE IF EXISTS staff');
$pdo->exec('CREATE TABLE staff (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL
)');
$pdo->exec('DROP TABLE IF EXISTS bike');
$pdo->exec('CREATE TABLE bike (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT
)');
$pdo->exec('DROP TABLE IF EXISTS delivery');
$pdo->exec('CREATE TABLE delivery (
    id          INTEGER PRIMARY KEY AUTOINCREMENT,
    init_date   DATETIME NOT NULL, 
    end_date    DATETIME,
    charge      FLOAT,
    fuel        FLOAT,
    distance    FLOAT
)');


