PRAGMA foreign_keys = ON;

create table moto (
    id INTEGER primary key AUTO_INCREMENT,
    immatriculation TEXT not null unique,
    versement_minimum REAL not null,
);

create table livreur (
    id INTEGER primary key AUTO_INCREMENT,
    nom TEXT not null,
);

create table depot (
    id INTEGER primary key AUTO_INCREMENT,
    nom TEXT not null,
);

create table zone (
    id INTEGER primary key AUTO_INCREMENT,
    nom TEXT not null,
);

create table trajet (
    id INTEGER primary key AUTO_INCREMENT,
    id_depot INTEGER not null,
    id_zone INTEGER not null,
    distance REAL not null,
    FOREIGN KEY (id_depot) REFERENCES depot(id),
    FOREIGN KEY (id_zone) REFERENCES zone(id),
);

create table tournee (
    id INTEGER primary key AUTO_INCREMENT,
    id_livreur INTEGER not null,
    id_moto INTEGER not null,
    id_trajet INTEGER not null,
    DATE_debut DATE not null,
    DATE_fin DATE not null,
    recette REAL not null,
    carburant REAL not null,
    FOREIGN KEY (id_livreur) REFERENCES livreur(id),
    FOREIGN KEY (id_moto) REFERENCES moto(id),
    FOREIGN KEY (id_trajet) REFERENCES trajet(id)
);

create table panne (
    id INTEGER primary key AUTO_INCREMENT,
    DATE_debut DATE not null,
    DATE_fin DATE not null,
);

create table parametre_salaire (
    id INTEGER primary key AUTO_INCREMENT,
    pourcentage_base REAL not null,
    pourcentage_haute REAL not null,
    DATE_debut_validite DATE not null,

);
