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

INSERT INTO tournees (date_debut, date_fin, livreur_id, moto_id, recette, carburant, depot_id, zone_id) VALUES
('2026-01-01 08:00:00 AM', '2026-01-01 10:00:00 AM', 1, 1, 10000, 5000, 1, 1),
('2026-01-01 11:00:00 AM', '2026-01-01 04:00:00 PM', 1, 1, 25000, 10000, 1, 2),
('2026-01-01 08:00:00 AM', '2026-01-01 12:00:00 PM', 2, 2, 30000, 10000, 2, 3),
('2026-01-01 08:00:00 AM', '2026-01-01 12:00:00 PM', 3, 3, 10000, 4500, 2, 4),
('2026-01-01 08:00:00 AM', '2026-01-01 12:00:00 PM', 4, 4, 50000, 20000, 1, 4),

('2026-02-01 08:00:00 AM', '2026-02-01 10:00:00 AM', 1, 1, 10000, 5000, 1, 1),
('2026-02-01 11:00:00 AM', '2026-02-01 04:00:00 PM', 1, 1, 25000, 10000, 1, 2),
('2026-02-01 08:00:00 AM', '2026-02-01 12:00:00 PM', 2, 2, 30000, 10000, 2, 3),
('2026-02-01 08:00:00 AM', '2026-02-01 12:00:00 PM', 3, 3, 10000, 4500, 2, 4),
('2026-02-01 08:00:00 AM', '2026-02-01 12:00:00 PM', 4, 4, 50000, 20000, 1, 4);