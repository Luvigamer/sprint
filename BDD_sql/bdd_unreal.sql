CREATE DATABASE IF NOT EXISTS bdd_unreal_groupeX
    CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE bdd_unreal_groupeX;

CREATE TABLE IF NOT EXISTS participants (
    id_participant INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    sexe CHAR(1) NOT NULL,
    date_naissance DATE NOT NULL,
    telephone VARCHAR(25) NOT NULL,
    ville VARCHAR(100) NOT NULL,
    mail VARCHAR(254) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS jeux_roles (
    id_jeu INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nom_jeu VARCHAR(150) NOT NULL UNIQUE,
    theme_jeu VARCHAR(100),
    description TEXT
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS jouer (
    id_participant INT UNSIGNED NOT NULL,
    id_jeu INT UNSIGNED NOT NULL,
    PRIMARY KEY (id_participant, id_jeu),
    FOREIGN KEY (id_participant) REFERENCES participants (id_participant),
    FOREIGN KEY (id_jeu) REFERENCES jeux_roles (id_jeu)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS utilisateurs (
    id_user INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    login VARCHAR(100) NOT NULL UNIQUE,
    mot_de_passe VARCHAR(255) NOT NULL,
    role VARCHAR(30) NOT NULL
) ENGINE=InnoDB;

START TRANSACTION;

INSERT INTO jeux_roles (nom_jeu) VALUES
    ('Château Falkenstein'),
    ('L''Appel de Cthulhu'),
    ('Tenebrae'),
    ('Deadlands'),
    ('WarsaW'),
    ('Terra Incognita : Voyages aux pays de nulle part'),
    ('Cold City'),
    ('La Brigade Chimérique (Éditions Sans Détour)'),
    ('Keltia'),
    ('Qin'),
    ('Aventures dans le Monde Intérieur'),
    ('Yggdrasill'),
    ('Les Lames du Cardinal'),
    ('Magic')
ON DUPLICATE KEY UPDATE nom_jeu = jeux_roles.nom_jeu;

INSERT INTO participants (nom, prenom, sexe, date_naissance, telephone, ville, mail) VALUES
    ('AGUINET', 'Maxence', 'M', '2005-07-26', '02 31 45 34 61', 'Caen', 'aguinem@gmail.com'),
    ('AVEL', 'Joyce', 'F', '2005-12-08', '03 12 42 36 54', 'Strasbourg', 'avelj@gmail.com'),
    ('BARBATIR', 'Tristan', 'M', '2005-03-06', '05 25 34 12 45', 'Bordeaux', 'barbatirt@gmail.com'),
    ('BATRIL', 'Nicolas', 'M', '2005-03-03', '02 33 12 09 11', 'Saint-Lô', 'batriln@gmail.com'),
    ('BENEAU', 'Fatima', 'F', '2005-01-15', '02 33 45 29 95', 'Coutances', 'beneauf@gmail.com'),
    ('BREAVOINE', 'Maxime', 'M', '2005-04-07', '02 33 74 12 34', 'Cherbourg', 'breavoinem@gmail.com'),
    ('BURELI', 'Martine', 'F', '2005-11-05', '02 31 31 23 22', 'Caen', 'burelim@gmail.com'),
    ('CHOUREAU', 'Kevin', 'M', '2005-12-24', '05 38 12 56 23', 'Toulouse', 'choureauk@gmail.com'),
    ('COMTE', 'Esteban', 'M', '2004-05-27', '05 47 26 12 58', 'Poitiers', 'comtee@gmail.com'),
    ('DUGRET', 'Marilyne', 'F', '2004-03-04', '01 25 36 45 33', 'Paris', 'dugretm@gmail.com'),
    ('ENALLIER', 'Mustapha', 'M', '2004-05-01', '01 78 56 48 95', 'Paris', 'enallierm@gmail.com')
ON DUPLICATE KEY UPDATE mail = participants.mail;

-- Trois inscriptions de démonstration choisies parmi les données de l'annexe.
INSERT INTO jouer (id_participant, id_jeu)
SELECT p.id_participant, j.id_jeu
FROM participants AS p
JOIN jeux_roles AS j ON j.nom_jeu IN ('Château Falkenstein', 'Tenebrae')
WHERE p.mail = 'aguinem@gmail.com'
ON DUPLICATE KEY UPDATE id_jeu = jouer.id_jeu;

INSERT INTO jouer (id_participant, id_jeu)
SELECT p.id_participant, j.id_jeu
FROM participants AS p
JOIN jeux_roles AS j ON j.nom_jeu = 'Tenebrae'
WHERE p.mail = 'avelj@gmail.com'
ON DUPLICATE KEY UPDATE id_jeu = jouer.id_jeu;

-- Remplacer le marqueur par le hash PHP du mot de passe admin avant import.
INSERT INTO utilisateurs (login, mot_de_passe, role)
VALUES ('admin', '__HASH_ADMIN__', 'admin')
ON DUPLICATE KEY UPDATE login = 'admin';

COMMIT;

-- Remplacer le marqueur par un mot de passe SQL privé avant import.
CREATE USER IF NOT EXISTS 'user_unreal_gX'@'localhost'
    IDENTIFIED BY '__MOT_DE_PASSE_SQL__';
GRANT SELECT, INSERT, UPDATE, DELETE ON `bdd\_unreal\_groupeX`.*
    TO 'user_unreal_gX'@'localhost';
