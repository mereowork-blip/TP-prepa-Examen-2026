-- Coopérative de livraison à moto - Antananarivo
-- Données de test (à exécuter après create_tables.sql)

INSERT INTO zone_livraison (id , nom) VALUES (1 , 'Analakely') , (2 , 'Ivandry') , (3 , 'Ankorondrano');

INSERT INTO depot (id , id_zone , nom) VALUES (1 , 1 , 'Depot Analakely') , (2 , 2 , 'Depot Ivandry');

INSERT INTO moto (id , kilom_eff , montant_benef)
VALUES (1 , 14 , 33000),
        (2 , 22 , 50000),
        (3 , 0 , 0);

INSERT INTO livreur (id , nom , prenom , date_naissance)
VALUES (1 , 'Rakotomalala' , 'Andry' , '1998-04-12'),
        (2 , 'Randrianarisoa' , 'Hery' , '2000-09-03'),
        (3 , 'Razafindrabe' , 'Mialy' , '1997-01-25');

-- Tournée = ALLER (dépôt -> zone) + RETOUR (zone -> dépôt)
-- Le livreur 1 change de moto d'un jour à l'autre (moto 1 le 01/12, moto 2 le 02/12)
INSERT INTO tournee (id , date_dtournee , heure_dtournee , date_ftournee , heure_ftournee , montant_recette , montant_carburant , id_moto , id_liv , kilom_total , id_depot_deb , id_depot_arr , id_zone_liv)
VALUES (1 , '2026-12-01' , '08:00' , '2026-12-01' , '10:30' , 45000 , 12000 , 1 , 1 , 14 , 1 , 1 , 2),
        (2 , '2026-12-01' , '13:00' , '2026-12-01' , '15:00' , 30000 , 8000 , 2 , 2 , 10 , 2 , 2 , 3),
        (3 , '2026-12-02' , '09:00' , '2026-12-02' , '11:00' , 38000 , 10000 , 2 , 1 , 12 , 1 , 1 , 3);

-- La panne de la moto 3 est à cheval sur novembre et décembre
INSERT INTO panne_moto (id , id_moto , date_deb , date_fin)
VALUES (1 , 3 , '2026-11-28' , '2026-12-03'),
        (2 , 1 , '2026-12-10' , '2026-12-12');
