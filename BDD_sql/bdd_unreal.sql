-- Sprint 1 : importer sur une base sans tables. Après le premier import,
-- utiliser la base existante. Remplir les deux marqueurs dans une copie privée.

CREATE DATABASE IF NOT EXISTS bdd_unreal_groupeX
    CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE bdd_unreal_groupeX;

CREATE TABLE participants (
    id_participant INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    sexe CHAR(1) NOT NULL,
    date_naissance DATE NOT NULL,
    telephone VARCHAR(25) NOT NULL,
    ville VARCHAR(100) NOT NULL,
    mail VARCHAR(254) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE jeux_roles (
    id_jeu INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nom_jeu VARCHAR(150) NOT NULL UNIQUE,
    theme_jeu VARCHAR(100),
    description TEXT
) ENGINE=InnoDB;

CREATE TABLE jouer (
    id_participant INT UNSIGNED NOT NULL,
    id_jeu INT UNSIGNED NOT NULL,
    PRIMARY KEY (id_participant, id_jeu),
    FOREIGN KEY (id_participant) REFERENCES participants (id_participant),
    FOREIGN KEY (id_jeu) REFERENCES jeux_roles (id_jeu)
) ENGINE=InnoDB;

CREATE TABLE utilisateurs (
    id_user INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    login VARCHAR(100) NOT NULL UNIQUE,
    mot_de_passe VARCHAR(255) NOT NULL,
    role VARCHAR(30) NOT NULL
) ENGINE=InnoDB;

INSERT INTO jeux_roles (id_jeu, nom_jeu) VALUES
    (1, 'Château Falkenstein'),
    (2, 'L''Appel de Cthulhu'),
    (3, 'Tenebrae'),
    (4, 'Deadlands'),
    (5, 'WarsaW'),
    (6, 'Terra Incognita : Voyages aux pays de nulle part'),
    (7, 'Cold City'),
    (8, 'La Brigade Chimérique (Éditions Sans Détour)'),
    (9, 'Keltia'),
    (10, 'Qin'),
    (11, 'Aventures dans le Monde Intérieur'),
    (12, 'Yggdrasill'),
    (13, 'Les Lames du Cardinal'),
    (14, 'Magic');

INSERT INTO participants (id_participant, nom, prenom, sexe, date_naissance, telephone, ville, mail) VALUES
    (1, 'AGUINET', 'Maxence', 'M', '2005-07-26', '02 31 45 34 61', 'Caen', 'aguinem@gmail.com'),
    (2, 'AVEL', 'Joyce', 'F', '2005-12-08', '03 12 42 36 54', 'Strasbourg', 'avelj@gmail.com'),
    (3, 'BARBATIR', 'Tristan', 'M', '2005-03-06', '05 25 34 12 45', 'Bordeaux', 'barbatirt@gmail.com'),
    (4, 'BATRIL', 'Nicolas', 'M', '2005-03-03', '02 33 12 09 11', 'Saint-Lô', 'batriln@gmail.com'),
    (5, 'BENEAU', 'Fatima', 'F', '2005-01-15', '02 33 45 29 95', 'Coutances', 'beneauf@gmail.com'),
    (6, 'BREAVOINE', 'Maxime', 'M', '2005-04-07', '02 33 74 12 34', 'Cherbourg', 'breavoinem@gmail.com'),
    (7, 'BURELI', 'Martine', 'F', '2005-11-05', '02 31 31 23 22', 'Caen', 'burelim@gmail.com'),
    (8, 'CHOUREAU', 'Kevin', 'M', '2005-12-24', '05 38 12 56 23', 'Toulouse', 'choureauk@gmail.com'),
    (9, 'COMTE', 'Esteban', 'M', '2004-05-27', '05 47 26 12 58', 'Poitiers', 'comtee@gmail.com'),
    (10, 'DUGRET', 'Marilyne', 'F', '2004-03-04', '01 25 36 45 33', 'Paris', 'dugretm@gmail.com'),
    (11, 'ENALLIER', 'Mustapha', 'M', '2004-05-01', '01 78 56 48 95', 'Paris', 'enallierm@gmail.com');

-- Chaque ligne contient le numéro du participant puis celui du jeu.
INSERT INTO jouer (id_participant, id_jeu) VALUES
    (1, 1),
    (1, 3),
    (2, 3);

-- Compte admin du site : remplacer le marqueur par le hash PHP du mot de passe
-- (résultat de password_hash) dans une copie privée avant import.
INSERT INTO utilisateurs (login, mot_de_passe, role)
VALUES ('admin', '__HASH_ADMIN__', 'admin');

-- Compte SQL dédié utilisé par Includes/cnx.php (pas root) : remplacer le
-- marqueur par un mot de passe privé avant import.
CREATE USER IF NOT EXISTS 'user_unreal_gX'@'localhost'
    IDENTIFIED BY '__MOT_DE_PASSE_SQL__';
GRANT SELECT, INSERT, UPDATE, DELETE ON `bdd\_unreal\_groupeX`.*
    TO 'user_unreal_gX'@'localhost';
