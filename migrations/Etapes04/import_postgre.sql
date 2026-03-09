/* ============================================================
   IMPORT COMPLET – PostgreSQL
   Recrée : tables + données + vues + fonctions/procédures + triggers
   ============================================================ */

-- ============================================================
-- 1) TABLES (Étape 2)
-- ============================================================

CREATE TABLE IF NOT EXISTS P09_PIECE (
    piece_id     SERIAL PRIMARY KEY,
    piece_lib    VARCHAR(50) NOT NULL,
    piece_val_mon NUMERIC(10,2) NOT NULL
);

CREATE TABLE IF NOT EXISTS P09_PAYS (
    pays_id        SERIAL PRIMARY KEY,
    pays_nom       VARCHAR(50) NOT NULL,
    pays_emetteur  BOOLEAN NOT NULL,
    pays_iso       VARCHAR(3) NOT NULL UNIQUE,
    pays_etat      VARCHAR(50) NOT NULL CHECK (pays_etat IN ('MICRO-ETAT','ETAT MEMBRE')),
    pays_adopt_euro INT NOT NULL CHECK (pays_adopt_euro >= 1999)
);

CREATE TABLE IF NOT EXISTS P09_COLLECTIONNEUR (
    collect_id     SERIAL PRIMARY KEY,
    collect_nom    VARCHAR(30) NOT NULL,
    collect_prenom VARCHAR(30) NOT NULL
);

CREATE TABLE IF NOT EXISTS P09_EMISSION (
    emiss_id      SERIAL PRIMARY KEY,
    emiss_nom     VARCHAR(30) NOT NULL,
    emiss_annee   VARCHAR(30) NOT NULL,
    emiss_atelier VARCHAR(30) NOT NULL,
    emiss_qtt     INT NOT NULL CHECK (emiss_qtt >= 0)
);

CREATE TABLE IF NOT EXISTS P09_VERSION (
    vers_id        SERIAL PRIMARY KEY,
    piece_id       INT NOT NULL REFERENCES P09_PIECE(piece_id),
    pays_id        INT NOT NULL REFERENCES P09_PAYS(pays_id),
    vers_ed_lim    BOOLEAN NOT NULL,
    vers_descrip   VARCHAR(255),
    vers_type      VARCHAR(13) NOT NULL CHECK (vers_type IN ('STANDARD','COMMEMORATIVE')),
    vers_diam_pc   INT NOT NULL,
    vers_met_pc    VARCHAR(30),
    vers_tranc_pc  VARCHAR(15),
    vers_mass_pc   NUMERIC(10,2) NOT NULL
);

CREATE TABLE IF NOT EXISTS P09_VERSION_EMISS (
    emiss_id INT NOT NULL REFERENCES P09_EMISSION(emiss_id),
    vers_id  INT NOT NULL REFERENCES P09_VERSION(vers_id),
    PRIMARY KEY (emiss_id, vers_id)
);

CREATE TABLE IF NOT EXISTS P09_COLLECTION (
    collect_id  INT NOT NULL REFERENCES P09_COLLECTIONNEUR(collect_id),
    vers_id     INT NOT NULL REFERENCES P09_VERSION(vers_id),
    collect_qtt INT NOT NULL CHECK (collect_qtt >= 0),
    PRIMARY KEY (collect_id, vers_id)
);

-- ============================================================
-- 2) DONNÉES (Étape 2)
-- ============================================================

INSERT INTO P09_PIECE(piece_id, piece_lib, piece_val_mon) VALUES
(1,'1 centime',0.01),
(2,'2 centimes',0.02),
(3,'5 centimes',0.05),
(4,'10 centimes',0.10),
(5,'20 centimes',0.20),
(6,'50 centimes',0.50),
(7,'1 euro',1.00),
(8,'2 euros',2.00);

INSERT INTO P09_PAYS(pays_id, pays_nom, pays_emetteur, pays_iso, pays_etat, pays_adopt_euro) VALUES
(1,'Allemagne',TRUE,'DE','ETAT MEMBRE',1999),
(2,'France',TRUE,'FR','ETAT MEMBRE',1999),
(3,'Italie',TRUE,'IT','ETAT MEMBRE',1999),
(4,'Espagne',TRUE,'ES','ETAT MEMBRE',1999),
(5,'Belgique',TRUE,'BE','ETAT MEMBRE',1999),
(6,'Vatican',TRUE,'VA','MICRO-ETAT',2002),
(7,'Portugal',TRUE,'PT','ETAT MEMBRE',1999),
(8,'Grece',TRUE,'GR','ETAT MEMBRE',2001),
(9,'Finlande',TRUE,'FI','ETAT MEMBRE',1999);

INSERT INTO P09_COLLECTIONNEUR(collect_id, collect_nom, collect_prenom) VALUES
(1,'Dubois','Marc'),
(2,'Lefevre','Sophie'),
(3,'Garcia','Antonio'),
(4,'Muller','Erika');

INSERT INTO P09_EMISSION(emiss_id, emiss_nom, emiss_annee, emiss_atelier, emiss_qtt) VALUES
(1,'Standard 2002','2002','Paris',5000000),
(2,'J. Chirac','2008','Rome',1000000),
(3,'50 ans Traité de Rome','2007','Berlin',2000000),
(4,'Commune de Paris','2021','Madrid',50000),
(5,'Jeux Olympiques Athenes 2004','2004','Athenes',34500000),
(6,'Elargissement UE 2004','2004','Helsinki',995000),
(7,'Serie standard 2002 Portugal','2002','Lisbonne',3000000);

INSERT INTO P09_VERSION(vers_id, piece_id, pays_id, vers_ed_lim, vers_descrip, vers_type, vers_diam_pc, vers_met_pc, vers_tranc_pc, vers_mass_pc) VALUES
(1,8,2,FALSE,'Design Marianne, version standard','STANDARD',2575,'CuNi/CuAlNi','Cannelée fine',8.50),
(2,7,1,FALSE,'Aigle héraldique, version standard','STANDARD',2325,'CuNi/CuAlNi','Cannelée',7.50),
(3,6,3,FALSE,'Statue de Marc Aurèle','STANDARD',2425,'Nordic Gold','Cannelée',7.80),
(4,8,4,TRUE,'Commémorative 50 ans Traité de Rome','COMMEMORATIVE',2575,'CuNi/CuAlNi','Inscription',8.50),
(5,1,5,FALSE,'Portrait du Roi Philippe','STANDARD',1625,'Acier cuivré','Lisse',2.30);

INSERT INTO P09_VERSION_EMISS(emiss_id, vers_id) VALUES
(1,1),
(1,2),
(1,3),
(3,4),
(1,5);

INSERT INTO P09_COLLECTION(collect_id, vers_id, collect_qtt) VALUES
(1,1,5),
(1,5,10),
(2,2,2),
(2,4,1);

-- ============================================================
-- 3) VUES (Étape 4)  => contenu de Etapes04/vues_postgres.sql
-- ============================================================

/* ============================================================
   VUES – VERSION POSTGRES - KILLIAN REINE
   ============================================================ */

CREATE OR REPLACE VIEW P09_vue_version_details AS
SELECT v.vers_id, v.vers_descrip, v.vers_type, p.piece_lib, pa.pays_nom
FROM P09_VERSION v
INNER JOIN P09_PIECE p ON v.piece_id = p.piece_id
INNER JOIN P09_PAYS pa ON v.pays_id = pa.pays_id;

CREATE OR REPLACE VIEW P09_vue_collectionneur_stock AS
SELECT c.collect_id, c.collect_nom, c.collect_prenom, co.vers_id, co.collect_qtt
FROM P09_COLLECTIONNEUR c
INNER JOIN P09_COLLECTION co ON c.collect_id = co.collect_id;

CREATE OR REPLACE VIEW vue_version_emissions AS
SELECT v.vers_id, e.emiss_nom, e.emiss_annee
FROM P09_VERSION v
INNER JOIN P09_VERSION_EMISS ve ON v.vers_id = ve.vers_id
INNER JOIN P09_EMISSION e ON ve.emiss_id = e.emiss_id;

CREATE OR REPLACE VIEW P09_vue_collection_detaille AS
SELECT c.collect_id, c.collect_nom, c.collect_prenom,
       v.vers_id, v.vers_descrip, p.piece_lib, pa.pays_nom,
       co.collect_qtt
FROM P09_COLLECTIONNEUR c
INNER JOIN P09_COLLECTION co ON c.collect_id = co.collect_id
INNER JOIN P09_VERSION v ON co.vers_id = v.vers_id
INNER JOIN P09_PIECE p ON v.piece_id = p.piece_id
INNER JOIN P09_PAYS pa ON v.pays_id = pa.pays_id;

-- ============================================================
-- 4) FONCTIONS / PROCÉDURES (Étape 4) => sans les appels de test
--     contenu basé sur Etapes04/FonctionProcedure_postgre.sql
-- ============================================================

--------------------------------------------------------------------------------------
-- Procédure permettant l'édition de données en fonction de paramètres d'entrée.
-- Elle met à jour, insère et supprime des collectionneurs et affiche le total.
--------------------------------------------------------------------------------------
CREATE OR REPLACE PROCEDURE P09_edition(co_id INT, co_nom VARCHAR, co_prenom VARCHAR)
LANGUAGE plpgsql
AS $$
DECLARE
    nbr_collectionneur INT;
BEGIN
    UPDATE P09_COLLECTIONNEUR
    SET collect_nom = co_nom, collect_prenom = co_prenom
    WHERE collect_id = co_id;

    IF NOT FOUND THEN
        INSERT INTO P09_COLLECTIONNEUR (collect_id, collect_nom, collect_prenom)
        VALUES (co_id, co_nom, co_prenom);
    END IF;

    DELETE FROM P09_COLLECTIONNEUR
    WHERE collect_id = co_id AND co_nom IS NULL AND co_prenom IS NULL;

    SELECT COUNT(*) INTO nbr_collectionneur FROM P09_COLLECTIONNEUR;
    RAISE NOTICE 'Nombre total de collectionneurs : %', nbr_collectionneur;
END;
$$;

--------------------------------------------------------------------------------------
-- Fonction simple : retourne le nombre total de versions.
--------------------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION P09_quantite()
RETURNS INT
LANGUAGE plpgsql
AS $$
DECLARE
    total_versions INT;
BEGIN
    SELECT COUNT(*) INTO total_versions FROM P09_VERSION;
    RETURN total_versions;
END;
$$;

--------------------------------------------------------------------------------------
-- Fonction simple : retourne la somme des valeurs faciales de toutes les pièces.
--------------------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION P09_valeur()
RETURNS NUMERIC
LANGUAGE plpgsql
AS $$
DECLARE
    total_valeur NUMERIC;
BEGIN
    SELECT SUM(piece_val_mon) INTO total_valeur FROM P09_PIECE;
    RETURN total_valeur;
END;
$$;

--------------------------------------------------------------------------------------
-- Procédure avec curseur paramétrique : affiche les émissions entre deux années.
--------------------------------------------------------------------------------------
CREATE OR REPLACE PROCEDURE P09_curseur_emission_simple(annee_min INT, annee_max INT)
LANGUAGE plpgsql
AS $$
DECLARE
    rec RECORD;
BEGIN
    FOR rec IN
        SELECT emiss_nom, emiss_annee FROM P09_EMISSION
        WHERE emiss_annee::INT BETWEEN annee_min AND annee_max
    LOOP
        RAISE NOTICE 'Emission: %, Année: %', rec.emiss_nom, rec.emiss_annee;
    END LOOP;
END;
$$;

-- ============================================================
-- 5) TRIGGERS (Étape 4) => contenu de Etapes04/Trigger_postgre.sql
-- ============================================================

-- Ajout d’une colonne destinée à stocker la valeur totale d’une ligne de collection.
-- j'ai ajouter cette colonne pour avoir une information calculable (quantité × valeur faciale de la piece) 
-- et donc elle est pas présente dans la table d’origine à l'etape 2.
-- Le Trigger Q1 mettra automatiquement à jour cette colonne à chaque insertion ou modification.
ALTER TABLE P09_COLLECTION
ADD COLUMN IF NOT EXISTS collect_val_tot NUMERIC(10,2);

-- Fonction de trigger : calcule la valeur totale d'une ligne de collection
CREATE OR REPLACE FUNCTION P09_trig_collection_valeur()
RETURNS TRIGGER AS
$$
DECLARE
    v_piece_val_mon  P09_PIECE.piece_val_mon%TYPE;
BEGIN
    SELECT pi.piece_val_mon
    INTO v_piece_val_mon
    FROM P09_VERSION v
    INNER JOIN P09_PIECE  pi ON pi.piece_id = v.piece_id
    WHERE v.vers_id = NEW.vers_id;

    NEW.collect_val_tot := NEW.collect_qtt * v_piece_val_mon;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER P09_trg_collection_valeur
BEFORE INSERT OR UPDATE ON P09_COLLECTION
FOR EACH ROW
EXECUTE FUNCTION P09_trig_collection_valeur();

-- Table de synthese pour avoir la valeur totale par collectionneur
CREATE TABLE IF NOT EXISTS P09_Collection_Val_Global (
    collect_id INT PRIMARY KEY,
    val_totale_global NUMERIC(12,2) NOT NULL
);

CREATE OR REPLACE FUNCTION P09_trig_collection_global()
RETURNS TRIGGER AS
$$
BEGIN
    DELETE FROM P09_Collection_Val_Global;

    INSERT INTO P09_Collection_Val_Global (collect_id, val_totale_global)
    SELECT collect_id, SUM(collect_val_tot)
    FROM P09_COLLECTION
    GROUP BY collect_id;

    RETURN NULL;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER P09_trg_collection_global
AFTER INSERT OR UPDATE OR DELETE ON P09_COLLECTION
FOR EACH STATEMENT
EXECUTE FUNCTION P09_trig_collection_global();
