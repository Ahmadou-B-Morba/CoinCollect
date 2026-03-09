-- ----------------------------------------------------------------------------
-- VERSION MYSQL
-- ----------------------------------------------------------------------------

-- Désactivation temporaire des contraintes de clés étrangères
SET FOREIGN_KEY_CHECKS = 0;

-- Suppression des triggers
DROP TRIGGER IF EXISTS P09_trg_collection_valeur;
DROP TRIGGER IF EXISTS P09_trg_collection_global;

-- Suppression des procédures
DROP PROCEDURE IF EXISTS P09_edition;
DROP PROCEDURE IF EXISTS P09_curseur_emission_simple;

-- Suppression des fonctions
DROP FUNCTION IF EXISTS P09_quantite;
DROP FUNCTION IF EXISTS p09_valeur;
DROP FUNCTION IF EXISTS P09_trig_collection_valeur;
DROP FUNCTION IF EXISTS P09_trig_collection_global;

-- Suppression des vues
DROP VIEW IF EXISTS P09_vue_version_details;
DROP VIEW IF EXISTS P09_vue_collectionneur_stock;
DROP VIEW IF EXISTS vue_version_emissions;
DROP VIEW IF EXISTS P09_vue_collection_detaille;

-- Suppression des tables
DROP TABLE IF EXISTS P09_Collection_Val_Global;
DROP TABLE IF EXISTS P09_COLLECTION;
DROP TABLE IF EXISTS P09_VERSION_EMISS;
DROP TABLE IF EXISTS P09_EMISSION;
DROP TABLE IF EXISTS P09_VERSION;
DROP TABLE IF EXISTS P09_PIECE;
DROP TABLE IF EXISTS P09_COLLECTIONNEUR;
DROP TABLE IF EXISTS P09_PAYS;

-- Réactivation des contraintes de clés étrangères
SET FOREIGN_KEY_CHECKS = 1;

