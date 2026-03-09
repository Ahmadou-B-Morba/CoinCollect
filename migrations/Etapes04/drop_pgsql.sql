-- ----------------------------------------------------------------------------
-- VERSION POSTGRESQL
-- ----------------------------------------------------------------------------

-- Suppression des triggers
DROP TRIGGER IF EXISTS P09_trg_collection_valeur ON P09_COLLECTION;
DROP TRIGGER IF EXISTS P09_trg_collection_global ON P09_COLLECTION;

-- Suppression des procédures
DROP PROCEDURE IF EXISTS P09_edition(INTEGER, VARCHAR(50), VARCHAR(50));
DROP PROCEDURE IF EXISTS P09_curseur_emission_simple(INTEGER, INTEGER);

-- Suppression des fonctions
DROP FUNCTION IF EXISTS P09_quantite();
DROP FUNCTION IF EXISTS p09_valeur(INTEGER, INTEGER);
DROP FUNCTION IF EXISTS P09_trig_collection_valeur();
DROP FUNCTION IF EXISTS P09_trig_collection_global();

-- Suppression des vues
DROP VIEW IF EXISTS P09_vue_version_details CASCADE;
DROP VIEW IF EXISTS P09_vue_collectionneur_stock CASCADE;
DROP VIEW IF EXISTS vue_version_emissions CASCADE;
DROP VIEW IF EXISTS P09_vue_collection_detaille CASCADE;

-- Suppression des tables (dans l'ordre des dépendances)
DROP TABLE IF EXISTS P09_Collection_Val_Global CASCADE;
DROP TABLE IF EXISTS P09_COLLECTION CASCADE;
DROP TABLE IF EXISTS P09_VERSION_EMISS CASCADE;
DROP TABLE IF EXISTS P09_EMISSION CASCADE;
DROP TABLE IF EXISTS P09_VERSION CASCADE;
DROP TABLE IF EXISTS P09_PIECE CASCADE;
DROP TABLE IF EXISTS P09_COLLECTIONNEUR CASCADE;
DROP TABLE IF EXISTS P09_PAYS CASCADE;

-- Suppression des séquences (si utilisées)
DROP SEQUENCE IF EXISTS seq_pays CASCADE;
DROP SEQUENCE IF EXISTS seq_collectionneur CASCADE;
DROP SEQUENCE IF EXISTS seq_piece CASCADE;
DROP SEQUENCE IF EXISTS seq_version CASCADE;
DROP SEQUENCE IF EXISTS seq_emission CASCADE;
DROP SEQUENCE IF EXISTS seq_collection CASCADE;

