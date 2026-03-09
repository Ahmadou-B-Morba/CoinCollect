-----------------------------------------------------------------------------------
-- Procédure permettant de modifier, insérer et supprimer des données.
-- Elle reçoit des paramètres et applique plusieurs opérations d’édition.
-----------------------------------------------------------------------------------
DROP PROCEDURE IF EXISTS P09_edition(co_id INTEGER, co_nom VARCHAR(50), co_prenom VARCHAR(50));

CREATE OR REPLACE PROCEDURE P09_edition(co_id INTEGER, co_nom VARCHAR(50), co_prenom VARCHAR(50))
AS $$
DECLARE
    nbr_collectionneur INTEGER;
BEGIN
    UPDATE p09_collectionneur
    SET collect_nom = co_nom,
        collect_prenom = co_prenom
    WHERE collect_id = 1;

    INSERT INTO p09_collectionneur(collect_nom, collect_prenom)
    VALUES (co_nom, co_prenom);

    DELETE FROM p09_collectionneur
    WHERE collect_id = 15;

    SELECT COUNT(*) INTO nbr_collectionneur
    FROM p09_collectionneur;

    RAISE NOTICE 'Le nombre de collectionneur:%', nbr_collectionneur;
END;
$$ LANGUAGE plpgsql;

CALL P09_edition(10, 'hugo', 'victor');



--------------------------------------------
-- Fonction retournant une valeur simple.
-- Elle calcule la somme totale de toutes les quantités.
--------------------------------------------
DROP FUNCTION IF EXISTS P09_quantite();

CREATE OR REPLACE FUNCTION P09_quantite()
RETURNS BIGINT
AS $$
DECLARE
    total BIGINT;
BEGIN
    SELECT SUM(emiss_qtt) INTO total
    FROM p09_emission;

    RAISE NOTICE 'La quantité totale de pièces est : %', total;

    RETURN total;
END;
$$ LANGUAGE plpgsql;

SELECT P09_quantite();



--------------------------------------------------
-- Fonction retournant un ensemble de valeurs.
-- Elle renvoie les pays dont l’ID se situe entre deux bornes.
--------------------------------------------------
DROP FUNCTION IF EXISTS p09_valeur(INTEGER, INTEGER);

CREATE OR REPLACE FUNCTION p09_valeur(deb INTEGER, fin INTEGER)
RETURNS TABLE (nom VARCHAR(50), iso VARCHAR(3))
AS $$
DECLARE
BEGIN
    RETURN QUERY
        SELECT pays_nom,
               pays_iso
        FROM p09_pays
        WHERE pays_id BETWEEN deb AND fin;
END;
$$ LANGUAGE plpgsql;

SELECT p09_valeur(0, 5);



------------------------------------------------------------
-- Procédure utilisant un curseur implicite paramétré.
-- Elle affiche toutes les émissions comprises entre deux années.
------------------------------------------------------------
DROP PROCEDURE IF EXISTS P09_curseur_emission_simple(INTEGER, INTEGER);

CREATE OR REPLACE PROCEDURE P09_curseur_emission_simple(annee_min INT, annee_max INT)
AS $$
DECLARE
    rec RECORD;
BEGIN
    FOR rec IN
        SELECT emiss_nom, emiss_annee
        FROM P09_EMISSION
        WHERE emiss_annee::INTEGER BETWEEN annee_min AND annee_max
    LOOP
        RAISE NOTICE 'Emission: %, Année: %', rec.emiss_nom, rec.emiss_annee;
    END LOOP;
END;
$$ LANGUAGE plpgsql;

CALL P09_curseur_emission_simple(1990, 2010);
