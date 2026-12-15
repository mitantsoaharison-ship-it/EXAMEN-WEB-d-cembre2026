INSERT INTO motos (nom, recette_minimum) VALUES
("moto 1", 50000),
("moto 2", 60000),
("moto 3", 70000),
("moto 4", 80000);

INSERT INTO livreurs (nom) VALUES
("livreur 1"),
("livreur 2"),
("livreur 3"),
("livreur 4");

INSERT INTO depots (nom) VALUES
("depot 1"),
("depot 2");

INSERT INTO zones (nom) VALUES
("Analakely"),
("Ivandry"),
("Cnaps"),
("Andoharanofotsy");

INSERT INTO distances (depot_id, zone_id, distance) VALUES 
(1, 1, 7.0),
(1, 2, 10.0),
(1, 3, 12.0),
(1, 4, 15.0),
(2, 1, 15.0),
(2, 2, 10.0),
(2, 3, 5.0),
(2, 4, 8.0);
