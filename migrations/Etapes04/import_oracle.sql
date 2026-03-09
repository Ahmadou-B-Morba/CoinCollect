/* ============================================================
   IMPORT COMPLET – ORACLE
   Recrée : tables + données + vues + procédures/fonctions + triggers
   ============================================================ */

-- ============================================================
-- 1) TABLES (Étape 2)  (Oracle : pas de BOOLEAN => NUMBER(1))
-- ============================================================

CREATE TABLE P09_PIECE (
    piece_id      NUMBER PRIMARY KEY,
    piece_lib     VARCHAR2(50) NOT NULL,
    piece_val_mon NUMBER(10,2) NOT NULL
);

CREATE TABLE P09_PAYS (
    pays_id         NUMBER PRIMARY KEY,
    pays_nom        VARCHAR2(50) NOT NULL,
    pays_emetteur   NUMBER(1) NOT NULL CHECK (pays_emetteur IN (0,1)),
    pays_iso        VARCHAR2(3) NOT NULL UNIQUE,
    pays_etat       VARCHAR2(50) NOT NULL CHECK (pays_etat IN ('MICRO-ETAT','ETAT MEMBRE')),
    pays_adopt_euro NUMBER NOT NULL CHECK (pays_adopt_euro >= 1999)
);

CREATE TABLE P09_COLLECTIONNEUR (
    collect_id     NUMBER PRIMARY KEY,
    collect_nom    VARCHAR2(30) NOT NULL,
    collect_prenom VARCHAR2(30) NOT NULL
);

-- Attention : vos fichiers Oracle utilisent P09_EMISSIONS (pluriel)
CREATE TABLE P09_EMISSIONS (
    emiss_id      NUMBER PRIMARY KEY,
    emiss_nom     VARCHAR2(30) NOT NULL,
    emiss_annee   VARCHAR2(30) NOT NULL,
    emiss_atelier VARCHAR2(30) NOT NULL,
    emiss_qtt     NUMBER NOT NULL CHECK (emiss_qtt >= 0)
);

CREATE TABLE P09_VERSION (
    vers_id       NUMBER PRIMARY KEY,
    piece_id      NUMBER NOT NULL REFERENCES P09_PIECE(piece_id),
    pays_id       NUMBER NOT NULL REFERENCES P09_PAYS(pays_id),
    vers_ed_lim   NUMBER(1) NOT NULL CHECK (vers_ed_lim IN (0,1)),
    vers_descrip  VARCHAR2(255),
    vers_type     VARCHAR2(13) NOT NULL CHECK (vers_type IN ('STANDARD','COMMEMORATIVE')),
    vers_diam_pc  NUMBER NOT NULL,
    vers_met_pc   VARCHAR2(30),
    vers_tranc_pc VARCHAR2(15),
    vers_mass_pc  NUMBER(10,2) NOT NULL
);

-- Attention : vos fichiers Oracle utilisent P09_VERSION_EMISS
CREATE TABLE P09_VERSION_EMISS (
    emiss_id NUMBER NOT NULL REFERENCES P09_EMISSIONS(emiss_id),
    vers_id  NUMBER NOT NULL REFERENCES P09_VERSION(vers_id),
    CONSTRAINT PK_P09_VERSION_EMISS PRIMARY KEY (emiss_id, vers_id)
);

CREATE TABLE P09_COLLECTION (
    collect_id  NUMBER NOT NULL REFERENCES P09_COLLECTIONNEUR(collect_id),
    vers_id     NUMBER NOT NULL REFERENCES P09_VERSION(vers_id),
    collect_qtt NUMBER NOT NULL CHECK (collect_qtt >= 0),
    CONSTRAINT PK_P09_COLLECTION PRIMARY KEY (collect_id, vers_id)
);

-- ============================================================
-- 2) DONNÉES (Étape 2)
-- ============================================================

INSERT INTO P09_PIECE(piece_id, piece_lib, piece_val_mon) VALUES (1,'1 centime',0.01);
INSERT INTO P09_PIECE(piece_id, piece_lib, piece_val_mon) VALUES (2,'2 centimes',0.02);
INSERT INTO P09_PIECE(piece_id, piece_lib, piece_val_mon) VALUES (3,'5 centimes',0.05);
INSERT INTO P09_PIECE(piece_id, piece_lib, piece_val_mon) VALUES (4,'10 centimes',0.10);
INSERT INTO P09_PIECE(piece_id, piece_lib, piece_val_mon) VALUES (5,'20 centimes',0.20);
INSERT INTO P09_PIECE(piece_id, piece_lib, piece_val_mon) VALUES (6,'50 centimes',0.50);
INSERT INTO P09_PIECE(piece_id, piece_lib, piece_val_mon) VALUES (7,'1 euro',1.00);
INSERT INTO P09_PIECE(piece_id, piece_lib, piece_val_mon) VALUES (8,'2 euros',2.00);

INSERT INTO P09_PAYS VALUES (1,'Allemagne',1,'DE','ETAT MEMBRE',1999);
INSERT INTO P09_PAYS VALUES (2,'France',1,'FR','ETAT MEMBRE',1999);
INSERT INTO P09_PAYS VALUES (3,'Italie',1,'IT','ETAT MEMBRE',1999);
INSERT INTO P09_PAYS VALUES (4,'Espagne',1,'ES','ETAT MEMBRE',1999);
INSERT INTO P09_PAYS VALUES (5,'Belgique',1,'BE','ETAT MEMBRE',1999);
INSERT INTO P09_PAYS VALUES (6,'Vatican',1,'VA','MICRO-ETAT',2002);
INSERT INTO P09_PAYS VALUES (7,'Portugal',1,'PT','ETAT MEMBRE',1999);
INSERT INTO P09_PAYS VALUES (8,'Grece',1,'GR','ETAT MEMBRE',2001);
INSERT INTO P09_PAYS VALUES (9,'Finlande',1,'FI','ETAT MEMBRE',1999);

INSERT INTO P09_COLLECTIONNEUR VALUES (1,'Dubois','Marc');
INSERT INTO P09_COLLECTIONNEUR VALUES (2,'Lefevre','Sophie');
INSERT INTO P09_COLLECTIONNEUR VALUES (3,'Garcia','Antonio');
INSERT INTO P09_COLLECTIONNEUR VALUES (4,'Muller','Erika');

INSERT INTO P09_EMISSIONS VALUES (1,'Standard 2002','2002','Paris',5000000);
INSERT INTO P09_EMISSIONS VALUES (2,'J. Chirac','2008','Rome',1000000);
INSERT INTO P09_EMISSIONS VALUES (3,'50 ans Traité de Rome','2007','Berlin',2000000);
INSERT INTO P09_EMISSIONS VALUES (4,'Commune de Paris','2021','Madrid',50000);
INSERT INTO P09_EMISSIONS VALUES (5,'Jeux Olympiques Athenes 2004','2004','Athenes',34500000);
INSERT INTO P09_EMISSIONS VALUES (6,'Elargissement UE 2004','2004','Helsinki',995000);
INSERT INTO P09_EMISSIONS VALUES (7,'Serie standard 2002 Portugal','2002','Lisbonne',3000000);

INSERT INTO P09_VERSION VALUES (1,8,2,0,'Design Marianne, version standard','STANDARD',2575,'CuNi/CuAlNi','Cannelée fine',8.50);
INSERT INTO P09_VERSION VALUES (2,7,1,0,'Aigle héraldique, version standard','STANDARD',2325,'CuNi/CuAlNi','Cannelée',7.50);
INSERT INTO P09_VERSION VALUES (3,6,3,0,'Statue de Marc Aurèle','STANDARD',2425,'Nordic Gold','Cannelée',7.80);
INSERT INTO P09_VERSION VALUES (4,8,4,1,'Commémorative 50 ans Traité de Rome','COMMEMORATIVE',2575,'CuNi/CuAlNi','Inscription',8.50);
INSERT INTO P09_VERSION VALUES (5,1,5,0,'Portrait du Roi Philippe','STANDARD',1625,'Acier cuivré','Lisse',2.30);

INSERT INTO P09_VERSION_EMISS VALUES (1,1);
INSERT INTO P09_VERSION_EMISS VALUES (1,2);
INSERT INTO P09_VERSION_EMISS VALUES (1,3);
INSERT INTO P09_VERSION_EMISS VALUES (3,4);
INSERT INTO P09_VERSION_EMISS VALUES (1,5);

INSERT INTO P09_COLLECTION VALUES (1,1,5);
INSERT INTO P09_COLLECTION VALUES (1,5,10);
INSERT INTO P09_COLLECTION VALUES (2,2,2);
INSERT INTO P09_COLLECTION VALUES (2,4,1);

COMMIT;

-- ============================================================
-- 3) VUES (Étape 4)  => contenu de Etapes04/vues_oracle.sql
-- ============================================================

/* ============================================================
   VUES – VERSION ORACLE - KILLIAN REINE
   ============================================================ */

CREATE OR REPLACE VIEW P09_VUE_VERSION_DETAILS AS
SELECT v.vers_id, v.vers_descrip, v.vers_type, p.piece_lib, pa.pays_nom
FROM P09_VERSION v
INNER JOIN P09_PIECE p ON v.piece_id = p.piece_id
INNER JOIN P09_PAYS pa ON v.pays_id = pa.pays_id;

CREATE OR REPLACE VIEW P09_VUE_COLLECTIONNEUR_STOCK AS
SELECT c.collect_id, c.collect_nom, c.collect_prenom, co.vers_id, co.collect_qtt
FROM P09_COLLECTIONNEUR c
INNER JOIN P09_COLLECTION co ON c.collect_id = co.collect_id;

CREATE OR REPLACE VIEW P09_VUE_VERSION_EMISSIONS AS
SELECT v.vers_id, e.emiss_nom, e.emiss_annee
FROM P09_VERSION v
INNER JOIN P09_VERSION_EMISS ve ON v.vers_id = ve.vers_id
INNER JOIN P09_EMISSIONS e ON ve.emiss_id = e.emiss_id;

CREATE OR REPLACE VIEW P09_VUE_COLLECTION_DETAILLE AS
SELECT c.collect_id, c.collect_nom, c.collect_prenom,
       v.vers_id, v.vers_descrip, p.piece_lib, pa.pays_nom,
       co.collect_qtt
FROM P09_COLLECTIONNEUR c
INNER JOIN P09_COLLECTION co ON c.collect_id = co.collect_id
INNER JOIN P09_VERSION v ON co.vers_id = v.vers_id
INNER JOIN P09_PIECE p ON v.piece_id = p.piece_id
INNER JOIN P09_PAYS pa ON v.pays_id = pa.pays_id;

-- ============================================================
-- 4) PROCÉDURES / FONCTIONS (Étape 4)  => versions Oracle propres (avec /)
-- ============================================================

--------------------------------------------------------------------------------------
-- Procédure permettant l'édition de données en fonction de paramètres d'entrée.
-- Elle met à jour, insère et supprime des collectionneurs et affiche le total.
--------------------------------------------------------------------------------------
CREATE OR REPLACE PROCEDURE P09_EDITION(co_id IN NUMBER, co_nom IN VARCHAR2, co_prenom IN VARCHAR2)
AS
    nbr_collectionneur NUMBER;
BEGIN
    UPDATE P09_COLLECTIONNEUR
    SET collect_nom = co_nom, collect_prenom = co_prenom
    WHERE collect_id = co_id;

    IF SQL%ROWCOUNT = 0 THEN
        INSERT INTO P09_COLLECTIONNEUR(collect_id, collect_nom, collect_prenom)
        VALUES (co_id, co_nom, co_prenom);
    END IF;

    IF co_nom IS NULL AND co_prenom IS NULL THEN
        DELETE FROM P09_COLLECTIONNEUR WHERE collect_id = co_id;
    END IF;

    SELECT COUNT(*) INTO nbr_collectionneur FROM P09_COLLECTIONNEUR;
    DBMS_OUTPUT.PUT_LINE('Nombre total de collectionneurs : ' || nbr_collectionneur);
END P09_EDITION;
/

--------------------------------------------------------------------------------------
-- Fonction simple : retourne le nombre total de versions.
--------------------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION P09_QUANTITE
RETURN NUMBER
AS
    total_versions NUMBER;
BEGIN
    SELECT COUNT(*) INTO total_versions FROM P09_VERSION;
    RETURN total_versions;
END P09_QUANTITE;
/

--------------------------------------------------------------------------------------
-- Fonction simple : retourne la somme des valeurs faciales de toutes les pièces.
--------------------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION P09_VALEUR
RETURN NUMBER
AS
    total_valeur NUMBER;
BEGIN
    SELECT SUM(piece_val_mon) INTO total_valeur FROM P09_PIECE;
    RETURN total_valeur;
END P09_VALEUR;
/

--------------------------------------------------------------------------------------
-- Procédure avec curseur paramétrique : affiche les émissions entre deux années.
--------------------------------------------------------------------------------------
CREATE OR REPLACE PROCEDURE P09_CURSEUR_EMISSION_SIMPLE(annee_min IN NUMBER, annee_max IN NUMBER)
AS
    CURSOR cur_emission IS
        SELECT emiss_nom, emiss_annee FROM P09_EMISSIONS
        WHERE TO_NUMBER(emiss_annee) BETWEEN annee_min AND annee_max;
BEGIN
    FOR rec IN cur_emission LOOP
        DBMS_OUTPUT.PUT_LINE('Emission: ' || rec.emiss_nom || ', Année: ' || rec.emiss_annee);
    END LOOP;
END P09_CURSEUR_EMISSION_SIMPLE;
/

-- ============================================================
-- 5) TRIGGERS (Étape 4)  => contenu Oracle (avec /)
-- ============================================================

-- Ajout d’une colonne destinée à stocker la valeur totale d’une ligne de collection.
-- j'ai ajouter cette colonne pour avoir une information calculable (quantité × valeur faciale de la piece) 
-- et donc elle est pas présente dans la table d’origine à l'etape 2.
-- Le Trigger Q1 mettra automatiquement à jour cette colonne à chaque insertion ou modification.
ALTER TABLE P09_COLLECTION
  ADD (collect_val_tot NUMBER(10,2));

-- Trigger row: mis à jour à chaque insertion ou modification
CREATE OR REPLACE TRIGGER P09_trg_collection_valeur
BEFORE INSERT OR UPDATE ON P09_COLLECTION
FOR EACH ROW
DECLARE
    v_piece_val_mon  P09_PIECE.piece_val_mon%TYPE;
BEGIN
    SELECT pi.piece_val_mon
    INTO v_piece_val_mon
    FROM P09_VERSION v
    INNER JOIN P09_PIECE  pi ON pi.piece_id = v.piece_id
    WHERE v.vers_id = :NEW.vers_id;

    :NEW.collect_val_tot := :NEW.collect_qtt * v_piece_val_mon;
END;
/

-- Table de synthese pour avoir la valeur totale par collectionneur
CREATE TABLE P09_Collection_Val_Global (
    collect_id        NUMBER PRIMARY KEY,
    val_totale_global NUMBER(12,2) NOT NULL
);

CREATE OR REPLACE TRIGGER P09_trg_collection_global
AFTER INSERT OR UPDATE OR DELETE ON P09_COLLECTION
DECLARE
BEGIN
    DELETE FROM P09_Collection_Val_Global;

    INSERT INTO P09_Collection_Val_Global (collect_id, val_totale_global)
    SELECT collect_id, SUM(collect_val_tot)
    FROM P09_COLLECTION
    GROUP BY collect_id;

    RETURN;
END;
/
