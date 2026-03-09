-- Table PIECE
CREATE TABLE IF NOT EXISTS P09_PIECE (
    piece_id SERIAL PRIMARY KEY,
    piece_lib VARCHAR(50) NOT NULL,
    piece_val_mon DECIMAL NOT NULL
);

-- Table PAYS
CREATE TABLE IF NOT EXISTS P09_PAYS (
    pays_id SERIAL PRIMARY KEY,
    pays_nom VARCHAR(50) NOT NULL,
    pays_emetteur BOOLEAN NOT NULL,
    pays_iso VARCHAR(50) NOT NULL UNIQUE,
    pays_etat VARCHAR(50) NOT NULL check(pays_etat IN ('MICRO-ETAT', 'ETAT MEMBRE')),
    pays_adopt_euro INTEGER NOT NULL CHECK (pays_adopt_euro >= 1999)
);

-- Table COLLECTIONNEUR
CREATE TABLE IF NOT EXISTS P09_COLLECTIONNEUR (
    collect_id SERIAL PRIMARY KEY,
    collect_nom VARCHAR(50) NOT NULL,
    collect_prenom VARCHAR(50) NOT NULL
);

-- Table EMISSION
CREATE TABLE IF NOT EXISTS P09_EMISSION (
    emiss_id SERIAL PRIMARY KEY,
    emiss_nom VARCHAR(50) NOT NULL,
    emiss_annee VARCHAR(50) NOT NULL,
    emiss_atelier VARCHAR(50) NOT NULL,
    emiss_qtt INTEGER NOT NULL CHECK(emiss_qtt >=0)
);

-- Table VERSION
CREATE TABLE IF NOT EXISTS P09_VERSION (
    vers_id SERIAL PRIMARY KEY,
    piece_id INT NOT NULL,
    pays_id INT NOT NULL,
    vers_ed_lim BOOLEAN,
    vers_descrip VARCHAR(500) NOT NULL,
    vers_type VARCHAR(50) CHECK (vers_type IN('STANDARD','COMMEMORATIVE')),
    vers_diam_pc INTEGER NOT NULL,
    vers_met_pc VARCHAR(50) NOT NULL,
    vers_tranc_pc VARCHAR(50) NOT NULL,
    vers_mass_pc FLOAT NOT NULL,
    CONSTRAINT fk_piece FOREIGN KEY (piece_id) REFERENCES P09_PIECE(piece_id) ON DELETE CASCADE,
    CONSTRAINT fk_pays FOREIGN KEY (pays_id) REFERENCES P09_PAYS(pays_id) ON DELETE CASCADE
);

-- Table COLLECTION
CREATE TABLE IF NOT EXISTS P09_COLLECTION (
    collect_id INT NOT NULL,
    vers_id INT NOT NULL,
    collect_qtt INTEGER NOT NULL CHECK (collect_qtt >= 0),
    PRIMARY KEY (collect_id, vers_id),
    CONSTRAINT fk_vers FOREIGN KEY (vers_id) REFERENCES P09_VERSION(vers_id) ON DELETE CASCADE,
    CONSTRAINT fk_collec_id FOREIGN KEY (collect_id) REFERENCES P09_COLLECTIONNEUR(collect_id) ON DELETE CASCADE
);

-- Table VERSION_EMISS
CREATE TABLE IF NOT EXISTS P09_VERSION_EMISS (
    emiss_id INT NOT NULL,
    vers_id INT NOT NULL,
    PRIMARY KEY (emiss_id, vers_id),
    CONSTRAINT fk_emiss FOREIGN KEY (emiss_id) REFERENCES P09_EMISSION(emiss_id) ON DELETE CASCADE,
    CONSTRAINT fk_vers_emiss FOREIGN KEY (vers_id) REFERENCES P09_VERSION(vers_id) ON DELETE CASCADE
);
