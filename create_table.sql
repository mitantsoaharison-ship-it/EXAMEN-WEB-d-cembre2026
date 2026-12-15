/*
                    ==== REGLES DE GESTION ====
    Impossible pour un livreur de changer de moto en pleine tournée
    Une moto doit au moins avoir 25 tournées dans son actif au cours d'un mois
    Chaque moto doit avoir un minimum de recette à aller chercher par jour 
    Une moto ne peut pas être utiliser par deux personnes au cours de deux tournées le même jour
    Un livreur ne peut pas effectuer plus de x livraisons par jour
    

    ===Livreurs===
    id
    nom

    ===Motos===
    id
    nom
    recette_minimum

    ===Depots===
    id
    nom

    ===Zones===
    id
    nom

    ===Distances===
    id          (pk)
    depot       (fk)
    zone        (fk)
    distance   - km

    ===Tournées===
    id          (pk)
    date_debut  
    date_fin 
    livreur     (fk)
    moto        (fk)
    recette   - float
    carburant - float
    depot       (fk)
    zone        (fk)

    ===Panne moto===
    id          (pk)
    moto        (fk)
    date_debut  
    date_fin

    ===Paramètre salaire===
    id            (pk)
    moto          (fk)
    pourcentage - float


*/

CREATE TABLE IF NOT EXISTS motos (
    id INT AUTO_INCREMENT PRIMARY KEY ,
    nom VARCHAR(100) NOT NULL,
    recette_minimum FLOAT
);

CREATE TABLE IF NOT EXISTS livreurs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS depots (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS zones (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL
);

CREATE TABLE distances (
    id        INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    depot_id  INT NOT NULL,
    zone_id   INT NOT NULL,
    distance  FLOAT NOT NULL, 
    CONSTRAINT fk_dist_depot FOREIGN KEY (depot_id) REFERENCES depots(id),
    CONSTRAINT fk_dist_zone  FOREIGN KEY (zone_id)  REFERENCES zones(id)
);
