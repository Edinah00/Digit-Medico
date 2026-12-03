drop database if exists Medecine;
CREATE DATABASE IF NOT EXISTS Medecine CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE Medecine;

CREATE TABLE patient (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    date_naissance DATE NOT NULL,
    sexe VARCHAR(20) NOT NULL,
    situation_maritale VARCHAR(40),
    telephone VARCHAR(30),
    adresse VARCHAR(255),
    email VARCHAR(150) NOT NULL UNIQUE
);

insert into patient (nom, prenom, date_naissance, sexe, situation_maritale, telephone, adresse, email) values
('Rabe', 'Hery', '1990-05-15', 'Masculin', 'Célibataire', '0341234567', 'Antananarivo', 'hery.rabe@example.com');
