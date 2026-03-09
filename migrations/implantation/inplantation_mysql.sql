/* ================================
   SUPPRESSION DES TABLES
   ================================ */

DROP TABLE IF EXISTS P09_Collection;
DROP TABLE IF EXISTS P09_Version_Emiss;
DROP TABLE IF EXISTS P09_Version;
DROP TABLE IF EXISTS P09_Emission;
DROP TABLE IF EXISTS P09_Collectionneur;
DROP TABLE IF EXISTS P09_Pays;
DROP TABLE IF EXISTS P09_Piece;

/* ================================
   CREATION DES TABLES DE BASE
   ================================ */

CREATE TABLE IF NOT EXISTS P09_Piece(
    piece_id INT AUTO_INCREMENT PRIMARY KEY ,
    piece_lib VARCHAR(50) NOT NULL,
    piece_val_mon FLOAT NOT NULL
);

CREATE TABLE IF NOT EXISTS P09_Pays(
    pays_id INT AUTO_INCREMENT PRIMARY KEY,
    pays_nom VARCHAR(50) NOT NULL,
    pays_emetteur BOOLEAN NOT NULL ,
    pays_iso VARCHAR (3) NOT NULL UNIQUE,
    pays_etat VARCHAR (50) NOT NULL
                CHECK (pays_etat IN('MICRO-ETAT','ETAT MEMBRE')),
    pays_adopt_euro INT NOT NULL CHECK (pays_adopt_euro >= 1999)

);

CREATE TABLE IF NOT EXISTS P09_Collectionneur (
    collect_id INT AUTO_INCREMENT PRIMARY KEY,
    collect_nom VARCHAR(30) NOT NULL,
    collect_prenom VARCHAR(30) NOT NULL
);

CREATE TABLE IF NOT EXISTS P09_Emission (
    emiss_id INT AUTO_INCREMENT PRIMARY KEY,
    emiss_nom VARCHAR(30) NOT NULL ,
    emiss_annee VARCHAR(30) NOT NULL ,
    emiss_atelier VARCHAR(30) NOT NULL ,
    emiss_qtt INT NOT NULL CHECK (emiss_qtt >=0)
);

CREATE TABLE IF NOT EXISTS P09_Version (
    vers_id INT AUTO_INCREMENT PRIMARY KEY,
    piece_id INT NOT NULL,
    pays_id INT NOT NULL,
    vers_ed_lim BOOLEAN NOT NULL,
    vers_descrip VARCHAR(255),
    vers_type VARCHAR(13) NOT NULL
                CHECK (vers_type IN('STANDARD','COMMEMORATIVE')),
    vers_diam_pc INT NOT NULL,
    vers_met_pc VARCHAR(30),
    vers_tranc_pc VARCHAR(15),
    vers_mass_pc FLOAT NOT NULL, -- Dans le rapport étape1 C'est un INT et pour des raisons pratiques et logique pour une masse on mettra un FLOAT.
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
