-- ----------------------------------------------------------------------------
-- VERSION ORACLE
-- ----------------------------------------------------------------------------

-- Suppression des triggers
DROP TRIGGER P09_trg_collection_valeur;
DROP TRIGGER P09_trg_collection_global;

-- Suppression des procédures
DROP PROCEDURE P09_edition;
DROP PROCEDURE P09_curseur_emission_simple;

-- Suppression des fonctions
DROP FUNCTION P09_quantite;
DROP FUNCTION P09_valeur;

-- Suppression des vues
DROP VIEW P09_vue_version_details;
DROP VIEW P09_vue_collectionneur_stock;
DROP VIEW P09_VUE_VERSION_EMISSIONS;
DROP VIEW P09_vue_collection_detaille;

-- Suppression des tables (dans l'ordre des dépendances)
DROP TABLE P09_Collection_Val_Global CASCADE CONSTRAINTS;
DROP TABLE P09_COLLECTION CASCADE CONSTRAINTS;
DROP TABLE P09_VERSION_EMISS CASCADE CONSTRAINTS;
DROP TABLE P09_EMISSIONS CASCADE CONSTRAINTS;
DROP TABLE P09_VERSION CASCADE CONSTRAINTS;
DROP TABLE P09_PIECE CASCADE CONSTRAINTS;
DROP TABLE P09_COLLECTIONNEUR CASCADE CONSTRAINTS;
DROP TABLE P09_PAYS CASCADE CONSTRAINTS;

-- Suppression des séquences (uniquement si elles existent réellement)
DROP SEQUENCE seq_pays;
DROP SEQUENCE seq_collectionneur;
DROP SEQUENCE seq_piece;
DROP SEQUENCE seq_version;
DROP SEQUENCE seq_emission;
DROP SEQUENCE seq_collection;
