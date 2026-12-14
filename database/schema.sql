PRAGMA foreign_keys = ON;

create table moto (
    id INT primary key AUTO_INCREMENT,
    immatriculation text not null unique,
    versement_minimum real not null,
);

create table livreur (
    id INT primary key AUTO_INCREMENT,
    nom text not null,
);

create table depot (
    id INT primary key AUTO_INCREMENT,
    nom text not null,
);

create table zone (
    id INT primary key AUTO_INCREMENT,
    nom text not null,
);

create table trajet (
    id INT primary key AUTO_INCREMENT,
    id_depot INT not null,
    id_zone INT not null,
    distance real not null,
    FOREIGN KEY (id_depot) REFERENCES depot(id),
    FOREIGN KEY (id_zone) REFERENCES zone(id),
);

create table tournee (
    id INT primary key AUTO_INCREMENT,
    id_livreur INT not null,
    id_moto INT not null,
    id_trajet INT not null,
    date_debut date not null,
    date_fin date not null,
    recette real not null,
    carburant real not null,
    FOREIGN KEY (id_livreur) REFERENCES livreur(id),
    FOREIGN KEY (id_moto) REFERENCES moto(id),
    FOREIGN KEY (id_trajet) REFERENCES trajet(id)
);

create table panne (
    id INT primary key AUTO_INCREMENT,
    date_debut date not null,
    date_fin date not null,
);

create table parametre_salaire (
    id INT primary key AUTO_INCREMENT,
    pourcentage_base real not null,
    pourcentage_haute real not null,
    date_debut_validite date not null,

);
