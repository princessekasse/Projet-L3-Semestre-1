
CREATE DATABASE brasil_burger;
USE brasil_burger;

CREATE TABLE client(
 id INT AUTO_INCREMENT PRIMARY KEY,
 nom VARCHAR(100),
 prenom VARCHAR(100),
 telephone VARCHAR(20),
 email VARCHAR(100),
 password VARCHAR(255)
);

CREATE TABLE gestionnaire(
 id INT AUTO_INCREMENT PRIMARY KEY,
 nom VARCHAR(100),
 email VARCHAR(100),
 password VARCHAR(255)
);

CREATE TABLE burger(
 id INT AUTO_INCREMENT PRIMARY KEY,
 nom VARCHAR(100),
 prix DOUBLE,
 image VARCHAR(255),
 archive BOOLEAN DEFAULT FALSE
);

CREATE TABLE menu(
 id INT AUTO_INCREMENT PRIMARY KEY,
 nom VARCHAR(100),
 image VARCHAR(255)
);

CREATE TABLE complement(
 id INT AUTO_INCREMENT PRIMARY KEY,
 nom VARCHAR(100),
 prix DOUBLE,
 image VARCHAR(255)
);

CREATE TABLE zone(
 id INT AUTO_INCREMENT PRIMARY KEY,
 nom VARCHAR(100),
 prix DOUBLE
);

CREATE TABLE livreur(
 id INT AUTO_INCREMENT PRIMARY KEY,
 nom VARCHAR(100),
 telephone VARCHAR(20),
 id_zone INT,
 FOREIGN KEY(id_zone) REFERENCES zone(id)
);

CREATE TABLE commande(
 id INT AUTO_INCREMENT PRIMARY KEY,
 date_commande DATETIME,
 etat VARCHAR(50),
 type VARCHAR(50),
 id_client INT,
 id_zone INT,
 FOREIGN KEY(id_client) REFERENCES client(id),
 FOREIGN KEY(id_zone) REFERENCES zone(id)
);

CREATE TABLE paiement(
 id INT AUTO_INCREMENT PRIMARY KEY,
 date_paiement DATETIME,
 montant DOUBLE,
 mode VARCHAR(20),
 id_commande INT UNIQUE,
 FOREIGN KEY(id_commande) REFERENCES commande(id)
);
