/* ============================================================
   VUES – VERSION ORACLE - KILLIAN REINE
   ============================================================ */

/* -----------------------------------------------------------
   VUE 1 : Détails complets d’une version de pièce
   ----------------------------------------------------------- */
CREATE OR REPLACE VIEW P09_VUE_VERSION_DETAILS AS
SELECT
    v.vers_id,
    p.piece_lib,
    p.piece_val_mon,
    pa.pays_nom,
    pa.pays_iso,
    v.vers_type,
    v.vers_descrip,
    v.vers_diam_pc,
    v.vers_met_pc,
    v.vers_tranc_pc,
    v.vers_mass_pc,
    v.vers_ed_lim   -- NUMBER(1) : 0 = NON, 1 = OUI
FROM P09_VERSION v
JOIN P09_PIECE p ON v.piece_id = p.piece_id
JOIN P09_PAYS pa ON v.pays_id = pa.pays_id;


/* -----------------------------------------------------------
   VUE 2 : Stock total de pièces par collectionneur
   ----------------------------------------------------------- */
CREATE OR REPLACE VIEW P09_VUE_COLLECTIONNEUR_STOCK AS
SELECT
    c.collect_id,
    c.collect_nom,
    c.collect_prenom,
    SUM(col.collect_qtt) AS nb_total_pieces
FROM P09_COLLECTIONNEUR c
LEFT JOIN P09_COLLECTION col
        ON c.collect_id = col.collect_id
GROUP BY
    c.collect_id,
    c.collect_nom,
    c.collect_prenom;


/* -----------------------------------------------------------
   VUE 3 : Historique des versions et émissions
   ----------------------------------------------------------- */
CREATE OR REPLACE VIEW P09_VUE_VERSION_EMISSIONS AS
SELECT
    v.vers_id,
    p.piece_lib,
    pa.pays_nom,
    e.emiss_nom,
    e.emiss_annee,
    e.emiss_atelier,
    e.emiss_qtt
FROM P09_VERSION v
JOIN P09_PIECE p ON v.piece_id = p.piece_id
JOIN P09_PAYS pa ON v.pays_id = pa.pays_id
JOIN P09_VERSION_EMISS ve ON v.vers_id = ve.vers_id
JOIN P09_EMISSIONS e ON ve.emiss_id = e.emiss_id;


/* -----------------------------------------------------------
   VUE 4 : Collection détaillée pour chaque collectionneur
   ----------------------------------------------------------- */
CREATE OR REPLACE VIEW P09_VUE_COLLECTION_DETAILLE AS
SELECT
    c.collect_nom,
    c.collect_prenom,
    col.collect_qtt,
    v.vers_descrip,
    p.piece_lib,
    p.piece_val_mon,
    pa.pays_nom
FROM P09_COLLECTION col
JOIN P09_COLLECTIONNEUR c ON col.collect_id = c.collect_id
JOIN P09_VERSION v ON col.vers_id = v.vers_id
JOIN P09_PIECE p ON v.piece_id = p.piece_id
JOIN P09_PAYS pa ON v.pays_id = pa.pays_id;

