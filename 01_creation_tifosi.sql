-- =====================================================
-- SCRIPT DE CREATION DE LA BASE DE DONNEES "TIFOSI"
-- Restaurant de Street-Food italien
-- =====================================================

-- 1. Creation de la base de donnees
CREATE DATABASE IF NOT EXISTS tifosi;
USE tifosi;

-- 2. Creation de l'utilisateur administrateur "tifosi"
CREATE USER IF NOT EXISTS 'tifosi'@'localhost' IDENTIFIED BY 'tifosi123';
GRANT ALL PRIVILEGES ON tifosi.* TO 'tifosi'@'localhost';
FLUSH PRIVILEGES;

-- =====================================================
-- 3. CREATION DES TABLES PRINCIPALES
-- =====================================================

-- Table client
CREATE TABLE client (
  id_client INT AUTO_INCREMENT PRIMARY KEY,
  nom_client VARCHAR(45) NOT NULL,
  age INT,
  cp_client INT
);

-- Table focaccia
CREATE TABLE focaccia (
  id_focaccia INT AUTO_INCREMENT PRIMARY KEY,
  nom_focaccia VARCHAR(45) NOT NULL,
  prix_focaccia FLOAT
);

-- Table ingredient
CREATE TABLE ingredient (
  id_ingredient INT AUTO_INCREMENT PRIMARY KEY,
  nom_ingredient VARCHAR(45) NOT NULL
);

-- Table marque
CREATE TABLE marque (
  id_marque INT AUTO_INCREMENT PRIMARY KEY,
  nom_marque VARCHAR(45) NOT NULL
);

-- Table boisson
CREATE TABLE boisson (
  id_boisson INT AUTO_INCREMENT PRIMARY KEY,
  nom_boisson VARCHAR(45) NOT NULL
);

-- Table menu
CREATE TABLE menu (
  id_menu INT AUTO_INCREMENT PRIMARY KEY,
  nom_menu VARCHAR(45) NOT NULL,
  prix_menu FLOAT
);

-- =====================================================
-- 4. CREATION DES TABLES DE LIAISON (relations)
-- =====================================================

-- achete : un client achete une focaccia (un jour donne)
CREATE TABLE achete (
  id_client INT,
  id_focaccia INT,
  jour DATE,
  PRIMARY KEY (id_client, id_focaccia),
  FOREIGN KEY (id_client) REFERENCES client(id_client),
  FOREIGN KEY (id_focaccia) REFERENCES focaccia(id_focaccia)
);

-- comprend : une focaccia comprend des ingredients
CREATE TABLE comprend (
  id_focaccia INT,
  id_ingredient INT,
  PRIMARY KEY (id_focaccia, id_ingredient),
  FOREIGN KEY (id_focaccia) REFERENCES focaccia(id_focaccia),
  FOREIGN KEY (id_ingredient) REFERENCES ingredient(id_ingredient)
);

-- est_constitue : un menu est constitue d'une focaccia
CREATE TABLE est_constitue (
  id_menu INT,
  id_focaccia INT,
  PRIMARY KEY (id_menu, id_focaccia),
  FOREIGN KEY (id_menu) REFERENCES menu(id_menu),
  FOREIGN KEY (id_focaccia) REFERENCES focaccia(id_focaccia)
);

-- contient : un menu contient une boisson
CREATE TABLE contient (
  id_menu INT,
  id_boisson INT,
  PRIMARY KEY (id_menu, id_boisson),
  FOREIGN KEY (id_menu) REFERENCES menu(id_menu),
  FOREIGN KEY (id_boisson) REFERENCES boisson(id_boisson)
);

-- appartient : une boisson appartient a une marque
CREATE TABLE appartient (
  id_boisson INT,
  id_marque INT,
  PRIMARY KEY (id_boisson, id_marque),
  FOREIGN KEY (id_boisson) REFERENCES boisson(id_boisson),
  FOREIGN KEY (id_marque) REFERENCES marque(id_marque)
);

-- paye : un client paye un menu (un jour donne)
CREATE TABLE paye (
  id_client INT,
  id_menu INT,
  jour DATE,
  PRIMARY KEY (id_client, id_menu),
  FOREIGN KEY (id_client) REFERENCES client(id_client),
  FOREIGN KEY (id_menu) REFERENCES menu(id_menu)
);
