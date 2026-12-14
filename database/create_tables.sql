-- Coopérative de livraison à moto - Antananarivo
-- Base SQLite : database/app.sqlite

DROP VIEW IF EXISTS bilan_vue;
DROP TABLE IF EXISTS panne_moto;
DROP TABLE IF EXISTS tournee;
DROP TABLE IF EXISTS depot;
DROP TABLE IF EXISTS livreur;
DROP TABLE IF EXISTS moto;
DROP TABLE IF EXISTS zone_livraison;

create table zone_livraison (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nom VARCHAR(50) NOT NULL
);

create table depot (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    id_zone INTEGER,
    nom VARCHAR(50) NOT NULL,
    FOREIGN KEY (id_zone) REFERENCES zone_livraison(id)
);

create table moto (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    kilom_eff INTEGER DEFAULT 0,
    montant_benef INTEGER DEFAULT 0
);

create table livreur (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nom VARCHAR(50) NOT NULL,
    prenom VARCHAR(50) NOT NULL,
    date_naissance DATE
);

create table tournee (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    date_dtournee DATE NOT NULL,
    heure_dtournee TIME NOT NULL,
    date_ftournee DATE NOT NULL,
    heure_ftournee TIME NOT NULL,
    montant_recette INTEGER NOT NULL,
    montant_carburant INTEGER NOT NULL,
    id_moto INTEGER,
    id_liv INTEGER,
    kilom_total INTEGER NOT NULL,
    id_depot_deb INTEGER,
    id_depot_arr INTEGER,
    id_zone_liv INTEGER,
    FOREIGN KEY (id_moto) REFERENCES moto(id),
    FOREIGN KEY (id_liv) REFERENCES livreur(id),
    FOREIGN KEY (id_depot_deb) REFERENCES depot(id),
    FOREIGN KEY (id_depot_arr) REFERENCES depot(id),
    FOREIGN KEY (id_zone_liv) REFERENCES zone_livraison(id)
);

create table panne_moto (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    id_moto INTEGER,
    date_deb DATE NOT NULL,
    date_fin DATE NOT NULL,
    FOREIGN KEY (id_moto) REFERENCES moto(id)
);

-- Bilan : bénéfice total par jour (bénéfice = recette - carburant)
create view bilan_vue as
select date_dtournee as date,
    sum(montant_recette - montant_carburant) as benef_total
from tournee
group by date_dtournee;
