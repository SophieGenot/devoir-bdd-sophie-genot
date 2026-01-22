CREATE DATABASE tifosi;
USE tifosi;

CREATE USER 'tifosi_user'@'localhost' IDENTIFIED BY 'bddtifosi';
GRANT ALL PRIVILEGES ON tifosi.* TO 'tifosi_user'@'localhost';
FLUSH PRIVILEGES;

-- Table client
CREATE TABLE client (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(50) NOT NULL,
  email VARCHAR(150) NOT NULL UNIQUE,
  code_postal INT
);

-- Table marque
CREATE TABLE marque (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(50) NOT NULL UNIQUE
);
-- Table boisson
CREATE TABLE boisson (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(50) NOT NULL UNIQUE,
  prix DECIMAL(5,2) NOT NULL,
  marque_id INT NOT NULL,
  FOREIGN KEY (marque_id) REFERENCES marque(id)
);

-- Table focaccia
CREATE TABLE focaccia (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(50) NOT NULL UNIQUE,
  prix DECIMAL(5,2) NOT NULL
);

-- Table ingredient
CREATE TABLE ingredient (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(100) NOT NULL UNIQUE
);

-- Table menu
CREATE TABLE menu (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(50) NOT NULL UNIQUE,
  prix DECIMAL(5,2) NOT NULL
);

-- menu <-> focaccia 
CREATE TABLE menu_focaccia (
  menu_id INT NOT NULL,
  focaccia_id INT NOT NULL,
  PRIMARY KEY (menu_id, focaccia_id),
  FOREIGN KEY (menu_id) REFERENCES menu(id),
  FOREIGN KEY (focaccia_id) REFERENCES focaccia(id)
);

-- menu <-> client
CREATE TABLE menu_client (
  menu_id INT NOT NULL,
  client_id INT NOT NULL,
  date_achat DATE,
  PRIMARY KEY (menu_id, client_id, date_achat),
  FOREIGN KEY (menu_id) REFERENCES menu(id),
  FOREIGN KEY (client_id) REFERENCES client(id)
);

-- menu <-> boisson
CREATE TABLE menu_boisson (
  menu_id INT NOT NULL,
  boisson_id INT NOT NULL,
  PRIMARY KEY (menu_id, boisson_id),
  FOREIGN KEY (menu_id) REFERENCES menu(id),
  FOREIGN KEY (boisson_id) REFERENCES boisson(id)
);

-- focaccia <-> ingredient 
CREATE TABLE focaccia_ingredient (
  focaccia_id INT NOT NULL,
  ingredient_id INT NOT NULL,
  quantite INT NOT NULL,
  PRIMARY KEY (focaccia_id, ingredient_id),
  FOREIGN KEY (focaccia_id) REFERENCES focaccia(id),
  FOREIGN KEY (ingredient_id) REFERENCES ingredient(id)
);