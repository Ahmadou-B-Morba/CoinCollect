/* ============================================================
   IMPORT COMPLET – MySQL
   Recrée : tables + données + vues
   ============================================================ */

SET FOREIGN_KEY_CHECKS = 0;

-- ============================================================
-- 1) TABLES (Étape 2)
-- ============================================================

CREATE TABLE IF NOT EXISTS P09_Piece(
    piece_id INT AUTO_INCREMENT PRIMARY KEY,
    piece_lib VARCHAR(50) NOT NULL,
    piece_val_mon FLOAT NOT NULL
);

CREATE TABLE IF NOT EXISTS P09_Pays(
    pays_id INT AUTO_INCREMENT PRIMARY KEY,
    pays_nom VARCHAR(50) NOT NULL,
    pays_emetteur BOOLEAN NOT NULL,
    pays_iso VARCHAR(3) NOT NULL UNIQUE,
    pays_etat VARCHAR(50) NOT NULL CHECK (pays_etat IN('MICRO-ETAT','ETAT MEMBRE')),
    pays_adopt_euro INT NOT NULL CHECK (pays_adopt_euro >= 1999)
);

CREATE TABLE IF NOT EXISTS P09_Collectionneur (
    collect_id INT AUTO_INCREMENT PRIMARY KEY,
    collect_nom VARCHAR(30) NOT NULL,
    collect_prenom VARCHAR(30) NOT NULL
);

CREATE TABLE IF NOT EXISTS P09_Emission (
    emiss_id INT AUTO_INCREMENT PRIMARY KEY,
    emiss_nom VARCHAR(30) NOT NULL,
    emiss_annee VARCHAR(30) NOT NULL,
    emiss_atelier VARCHAR(30) NOT NULL,
    emiss_qtt INT NOT NULL CHECK (emiss_qtt >= 0)
);

CREATE TABLE IF NOT EXISTS P09_Version (
    vers_id INT AUTO_INCREMENT PRIMARY KEY,
    piece_id INT NOT NULL,
    pays_id INT NOT NULL,
    vers_ed_lim BOOLEAN NOT NULL,
    vers_descrip VARCHAR(255),
    vers_type VARCHAR(13) NOT NULL CHECK (vers_type IN('STANDARD','COMMEMORATIVE')),
    vers_diam_pc INT NOT NULL,
    vers_met_pc VARCHAR(30),
    vers_tranc_pc VARCHAR(15),
    vers_mass_pc FLOAT NOT NULL,
    FOREIGN KEY (piece_id) REFERENCES P09_Piece(piece_id),
    FOREIGN KEY (pays_id) REFERENCES P09_Pays(pays_id)
);

CREATE TABLE IF NOT EXISTS P09_Version_Emiss (
    emiss_id INT NOT NULL,
    vers_id INT NOT NULL,
    PRIMARY KEY (emiss_id, vers_id),
    FOREIGN KEY (emiss_id) REFERENCES P09_Emission(emiss_id),
    FOREIGN KEY (vers_id) REFERENCES P09_Version(vers_id)
);

CREATE TABLE IF NOT EXISTS P09_Collection (
    collect_id INT NOT NULL,
    vers_id INT NOT NULL,
    collect_qtt INT NOT NULL CHECK (collect_qtt >= 0),
    PRIMARY KEY (collect_id, vers_id),
    FOREIGN KEY (collect_id) REFERENCES P09_Collectionneur(collect_id),
    FOREIGN KEY (vers_id) REFERENCES P09_Version(vers_id)
);

-- ============================================================
-- 2) DONNÉES (Étape 2)
-- ============================================================

INSERT INTO P09_Piece (piece_lib, piece_val_mon) VALUES
('1 centime', 0.01),
('2 centimes', 0.02),
('5 centimes', 0.05),
('10 centimes', 0.10),
('20 centimes', 0.20),
('50 centimes', 0.50),
('1 euro', 1.00),
('2 euros', 2.00);

INSERT INTO P09_Pays (pays_nom, pays_emetteur, pays_iso, pays_etat, pays_adopt_euro) VALUES
('Allemagne', TRUE, 'DE', 'ETAT MEMBRE', 1999),
('France', TRUE, 'FR', 'ETAT MEMBRE', 1999),
('Italie', TRUE, 'IT', 'ETAT MEMBRE', 1999),
('Espagne', TRUE, 'ES', 'ETAT MEMBRE', 1999),
('Belgique', TRUE, 'BE', 'ETAT MEMBRE', 1999),
('Vatican', TRUE, 'VA', 'MICRO-ETAT', 2002),
('Portugal', TRUE, 'PT', 'ETAT MEMBRE', 1999),
('Grece', TRUE, 'GR', 'ETAT MEMBRE', 2001),
('Finlande', TRUE, 'FI', 'ETAT MEMBRE', 1999);

INSERT INTO P09_Collectionneur (collect_nom, collect_prenom) VALUES
('Dubois', 'Marc'),
('Lefevre', 'Sophie'),
('Garcia', 'Antonio'),
('Muller', 'Erika');

INSERT INTO P09_Emission (emiss_nom, emiss_annee, emiss_atelier, emiss_qtt) VALUES
('Standard 2002', '2002', 'Paris', 5000000),
('J. Chirac', '2008', 'Rome', 1000000),
('50 ans Traité de Rome', '2007', 'Berlin', 2000000),
('Commune de Paris', '2021', 'Madrid', 50000),
('Jeux Olympiques Athenes 2004', '2004', 'Athenes', 34500000),
('Elargissement UE 2004', '2004', 'Helsinki', 995000),
('Serie standard 2002 Portugal', '2002', 'Lisbonne', 3000000);

INSERT INTO P09_Version (piece_id, pays_id, vers_ed_lim, vers_descrip, vers_type, vers_diam_pc, vers_met_pc, vers_tranc_pc, vers_mass_pc) VALUES
((SELECT piece_id FROM P09_Piece WHERE piece_lib = '2 euros'), (SELECT pays_id FROM P09_Pays WHERE pays_nom = 'France'), FALSE, 'Design Marianne, version standard', 'STANDARD', 2575, 'CuNi/CuAlNi', 'Cannelée fine', 8.50),
((SELECT piece_id FROM P09_Piece WHERE piece_lib = '1 euro'), (SELECT pays_id FROM P09_Pays WHERE pays_nom = 'Allemagne'), FALSE, 'Aigle héraldique, version standard', 'STANDARD', 2325, 'CuNi/CuAlNi', 'Cannelée', 7.50),
((SELECT piece_id FROM P09_Piece WHERE piece_lib = '50 centimes'), (SELECT pays_id FROM P09_Pays WHERE pays_nom = 'Italie'), FALSE, 'Statue de Marc Aurèle', 'STANDARD', 2425, 'Nordic Gold', 'Cannelée', 7.80),
((SELECT piece_id FROM P09_Piece WHERE piece_lib = '2 euros'), (SELECT pays_id FROM P09_Pays WHERE pays_nom = 'Espagne'), TRUE, 'Commémorative 50 ans Traité de Rome', 'COMMEMORATIVE', 2575, 'CuNi/CuAlNi', 'Inscription', 8.50),
((SELECT piece_id FROM P09_Piece WHERE piece_lib = '1 centime'), (SELECT pays_id FROM P09_Pays WHERE pays_nom = 'Belgique'), FALSE, 'Portrait du Roi Philippe', 'STANDARD', 1625, 'Acier cuivré', 'Lisse', 2.30);

INSERT INTO P09_Version_Emiss (emiss_id, vers_id) VALUES
((SELECT emiss_id FROM P09_Emission WHERE emiss_nom = 'Standard 2002'), (SELECT vers_id FROM P09_Version WHERE vers_descrip = 'Design Marianne, version standard')),
((SELECT emiss_id FROM P09_Emission WHERE emiss_nom = 'Standard 2002'), (SELECT vers_id FROM P09_Version WHERE vers_descrip = 'Aigle héraldique, version standard')),
((SELECT emiss_id FROM P09_Emission WHERE emiss_nom = 'Standard 2002'), (SELECT vers_id FROM P09_Version WHERE vers_descrip = 'Statue de Marc Aurèle')),
((SELECT emiss_id FROM P09_Emission WHERE emiss_nom = '50 ans Traité de Rome'), (SELECT vers_id FROM P09_Version WHERE vers_descrip = 'Commémorative 50 ans Traité de Rome')),
((SELECT emiss_id FROM P09_Emission WHERE emiss_nom = 'Standard 2002'), (SELECT vers_id FROM P09_Version WHERE vers_descrip = 'Portrait du Roi Philippe'));

INSERT INTO P09_Collection (collect_id, vers_id, collect_qtt) VALUES
((SELECT collect_id FROM P09_Collectionneur WHERE collect_nom = 'Dubois' AND collect_prenom = 'Marc'), (SELECT vers_id FROM P09_Version WHERE vers_descrip = 'Design Marianne, version standard'), 5),
((SELECT collect_id FROM P09_Collectionneur WHERE collect_nom = 'Dubois' AND collect_prenom = 'Marc'), (SELECT vers_id FROM P09_Version WHERE vers_descrip = 'Portrait du Roi Philippe'), 10),
((SELECT collect_id FROM P09_Collectionneur WHERE collect_nom = 'Lefevre' AND collect_prenom = 'Sophie'), (SELECT vers_id FROM P09_Version WHERE vers_descrip = 'Aigle héraldique, version standard'), 2),
((SELECT collect_id FROM P09_Collectionneur WHERE collect_nom = 'Lefevre' AND collect_prenom = 'Sophie'), (SELECT vers_id FROM P09_Version WHERE vers_descrip = 'Commémorative 50 ans Traité de Rome'), 1);

-- ============================================================
-- 3) VUES (Étape 4) => contenu de Etapes04/vues_mysql.sql
-- ============================================================

/* ============================================================
   VUES – VERSION MYSQL - KILLIAN REINE
   ============================================================ */

CREATE OR REPLACE VIEW P09_vue_version_details AS
SELECT v.vers_id, v.vers_descrip, v.vers_type, p.piece_lib, pa.pays_nom
FROM P09_Version v
INNER JOIN P09_Piece p ON v.piece_id = p.piece_id
INNER JOIN P09_Pays pa ON v.pays_id = pa.pays_id;

CREATE OR REPLACE VIEW P09_vue_collectionneur_stock AS
SELECT c.collect_id, c.collect_nom, c.collect_prenom, co.vers_id, co.collect_qtt
FROM P09_Collectionneur c
INNER JOIN P09_Collection co ON c.collect_id = co.collect_id;

CREATE OR REPLACE VIEW P09_vue_version_emissions AS
SELECT v.vers_id, e.emiss_nom, e.emiss_annee
FROM P09_Version v
INNER JOIN P09_Version_Emiss ve ON v.vers_id = ve.vers_id
INNER JOIN P09_Emission e ON ve.emiss_id = e.emiss_id;

CREATE OR REPLACE VIEW P09_vue_collection_detaille AS
SELECT c.collect_id, c.collect_nom, c.collect_prenom,
       v.vers_id, v.vers_descrip, p.piece_lib, pa.pays_nom,
       co.collect_qtt
FROM P09_Collectionneur c
INNER JOIN P09_Collection co ON c.collect_id = co.collect_id
INNER JOIN P09_Version v ON co.vers_id = v.vers_id
INNER JOIN P09_Piece p ON v.piece_id = p.piece_id
INNER JOIN P09_Pays pa ON v.pays_id = pa.pays_id;

SET FOREIGN_KEY_CHECKS = 1;
