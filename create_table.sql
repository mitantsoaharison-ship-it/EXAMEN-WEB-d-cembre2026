/*
                    ==== REGLES DE GESTION ====
    Impossible pour un livreur de changer de moto en pleine tournée
    Une moto doit au moins avoir 25 tournées dans son actif au cours d'un mois
    Chaque moto doit avoir un minimum de recette à aller chercher par jour 
    Une moto ne peut pas être utiliser par deux personnes au cours de deux tournées le même jour
    Un livreur ne peut pas effectuer plus de x livraisons par jour
    La date de début doit être inférieur ou égal à la date de fin
    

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

CREATE TABLE IF NOT EXISTS distances (
    id        INT AUTO_INCREMENT PRIMARY KEY,
    depot_id  INT NOT NULL,
    zone_id   INT NOT NULL,
    distance  FLOAT NOT NULL, 
    CONSTRAINT fk_dist_depot FOREIGN KEY (depot_id) REFERENCES depots(id),
    CONSTRAINT fk_dist_zone  FOREIGN KEY (zone_id)  REFERENCES zones(id)
);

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
);

CREATE TABLE IF NOT EXISTS pannes_moto (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    moto_id     INT NOT NULL,
    date_debut  DATETIME NOT NULL,
    date_fin    DATETIME,
    CONSTRAINT fk_panne_moto  FOREIGN KEY (moto_id) REFERENCES motos(id),
    CONSTRAINT ck_panne_dates CHECK (date_fin IS NULL OR date_fin >= date_debut)
);