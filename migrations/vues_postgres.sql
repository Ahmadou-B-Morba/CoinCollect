/* ============================================================
   VUES - VERSION POSTGRES - KILLIAN REINE
   ============================================================ */

---------------------------------------------------------------
-- VUE 1 : Détails complets d’une version de pièce
---------------------------------------------------------------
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
FROM  p09_version v
JOIN P09_PIECE p ON v.piece_id = p.piece_id
JOIN P09_PAYS pa ON v.pays_id = pa.pays_id;

---------------------------------------------------------------
-- VUE 2 : Stock total de pièces par collectionneur
---------------------------------------------------------------
CREATE OR REPLACE VIEW P09_vue_collectionneur_stock AS
SELECT
    c.collect_id,
    c.collect_nom,
    c.collect_prenom,
    SUM(col.collect_qtt) AS nb_total_pieces
FROM P09_COLLECTIONNEUR c
LEFT JOIN P09_COLLECTION col ON c.collect_id = col.collect_id
GROUP BY c.collect_id, c.collect_nom, c.collect_prenom;

---------------------------------------------------------------
-- VUE 3 : Historique des versions et émissions
---------------------------------------------------------------
CREATE OR REPLACE VIEW vue_version_emissions AS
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
JOIN P09_EMISSION e ON ve.emiss_id = e.emiss_id
ORDER BY e.emiss_annee;

---------------------------------------------------------------
-- VUE 4 : Collection détaillée pour chaque collectionneur
---------------------------------------------------------------
CREATE OR REPLACE VIEW P09_vue_collection_detaille AS
SELECT
    c.collect_nom,
    c.collect_prenom,
    col.collect_qtt,

    -- Informations sur la version
    v.vers_descrip,

    -- Informations sur la pièce
    p.piece_lib,
    p.piece_val_mon,

    -- Informations sur le pays émetteur
    pa.pays_nom
FROM P09_COLLECTION col
JOIN P09_COLLECTIONNEUR c ON col.collect_id = c.collect_id
JOIN P09_VERSION v          ON col.vers_id = v.vers_id
JOIN P09_PIECE p            ON v.piece_id = p.piece_id
JOIN P09_PAYS pa            ON v.pays_id = pa.pays_id
ORDER BY (c.collect_prenom, c.collect_nom);
