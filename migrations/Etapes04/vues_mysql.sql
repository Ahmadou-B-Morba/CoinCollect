/* ============================================================
   VUES - VERSION MYSQL - KILLIAN REINE
   ============================================================ */

-- -------------------------------------------------------------
-- VUE 1 : Détails complets d'une version de pièce
-- -------------------------------------------------------------
CREATE OR REPLACE VIEW P09_vue_version_details AS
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
    v.vers_ed_lim
FROM P09_Version v
JOIN P09_Piece p ON v.piece_id = p.piece_id
JOIN P09_Pays pa ON v.pays_id = pa.pays_id;

-- -------------------------------------------------------------
-- VUE 2 : Stock total de pièces par collectionneur
-- -------------------------------------------------------------
CREATE OR REPLACE VIEW P09_vue_collectionneur_stock AS
SELECT
    c.collect_id,
    c.collect_nom,
    c.collect_prenom,
    SUM(col.collect_qtt) AS nb_total_pieces
FROM P09_Collectionneur c
LEFT JOIN P09_Collection col ON c.collect_id = col.collect_id
GROUP BY c.collect_id, c.collect_nom, c.collect_prenom;

-- -------------------------------------------------------------
-- VUE 3 : Historique des versions et émissions
-- -------------------------------------------------------------
CREATE OR REPLACE VIEW P09_vue_version_emissions AS
SELECT
    v.vers_id,
    p.piece_lib,
    pa.pays_nom,
    e.emiss_nom,
    e.emiss_annee,
    e.emiss_atelier,
    e.emiss_qtt
FROM P09_Version v
JOIN P09_Piece p ON v.piece_id = p.piece_id
JOIN P09_Pays pa ON v.pays_id = pa.pays_id
JOIN P09_Version_Emiss ve ON v.vers_id = ve.vers_id
JOIN P09_Emission e ON ve.emiss_id = e.emiss_id;

-- -------------------------------------------------------------
-- VUE 4 : Collection détaillée pour chaque collectionneur
-- -------------------------------------------------------------
CREATE OR REPLACE VIEW P09_vue_collection_detaille AS
SELECT
    c.collect_nom,
    c.collect_prenom,
    col.collect_qtt,
    v.vers_descrip,
    p.piece_lib,
    p.piece_val_mon,
    pa.pays_nom
FROM P09_Collection col
JOIN P09_Collectionneur c ON col.collect_id = c.collect_id
JOIN P09_Version v ON col.vers_id = v.vers_id
JOIN P09_Piece p ON v.piece_id = p.piece_id
JOIN P09_Pays pa ON v.pays_id = pa.pays_id;