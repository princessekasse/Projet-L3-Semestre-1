
CREATE DATABASE brasil_burger;
USE brasil_burger;

CREATE TABLE client (
 id INT AUTO_INCREMENT PRIMARY KEY,
 nom VARCHAR(100),
 prenom VARCHAR(100),
 telephone VARCHAR(20),
 email VARCHAR(100),
 password VARCHAR(255)
);

CREATE TABLE burger (
 id INT AUTO_INCREMENT PRIMARY KEY,
 nom VARCHAR(100),
 prix DOUBLE,
 image VARCHAR(255)
);

CREATE TABLE menu (
 id INT AUTO_INCREMENT PRIMARY KEY,
 nom VARCHAR(100),
 image VARCHAR(255)
);

CREATE TABLE complement (
 id INT AUTO_INCREMENT PRIMARY KEY,
 nom VARCHAR(100),
 prix DOUBLE
);

CREATE TABLE commande (
 id INT AUTO_INCREMENT PRIMARY KEY,
 client_id INT,
 type_commande VARCHAR(50),
 etat VARCHAR(50),
 date_commande DATETIME,
 total DOUBLE
);

CREATE TABLE paiement (
 id INT AUTO_INCREMENT PRIMARY KEY,
 commande_id INT UNIQUE,
 montant DOUBLE,
 date_paiement DATETIME,
 mode_paiement VARCHAR(20)
);
