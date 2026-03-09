--------------------------------------------------------------------------------------
-- Procédure permettant l'édition de données en fonction de paramètres d'entrée.
-- Elle met à jour, insère et supprime des collectionneurs et affiche le total.
--------------------------------------------------------------------------------------
CREATE OR REPLACE PROCEDURE P09_EDITION(co_id IN NUMBER, co_nom IN VARCHAR2, co_prenom IN VARCHAR2)
AS
    nbr_collectionneur NUMBER;
BEGIN
    UPDATE P09_COLLECTIONNEUR SET collect_nom = co_nom, collect_prenom = co_prenom WHERE collect_id = co_id;
    INSERT INTO P09_COLLECTIONNEUR(collect_nom, collect_prenom) VALUES (co_nom, co_prenom);
    DELETE FROM P09_COLLECTIONNEUR WHERE collect_id = 15;
    SELECT COUNT(*) INTO nbr_collectionneur FROM P09_COLLECTIONNEUR;
    DBMS_OUTPUT.PUT_LINE('Le nombre de collectionneur: ' || nbr_collectionneur);
    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END P09_EDITION;

BEGIN P09_EDITION(10,'hugo','victor'); END;

--------------------------------------------
-- Fonction retournant une valeur simple.
-- Elle calcule la somme totale de toutes les quantités.
--------------------------------------------
CREATE OR REPLACE FUNCTION P09_QUANTITE RETURN NUMBER
AS
    total NUMBER;
BEGIN
    SELECT SUM(emiss_qtt) INTO total FROM P09_EMISSIONS;
    DBMS_OUTPUT.PUT_LINE('La quantité totale de pièces est : ' || total);
    RETURN total;
END P09_QUANTITE;

SELECT P09_QUANTITE FROM dual;

-----------------------------------------------------
-- Fonction retournant un ensemble de valeurs.
-- Elle renvoie les pays dont l’ID se situe entre deux bornes.
-----------------------------------------------------
CREATE OR REPLACE FUNCTION P09_VALEUR(deb IN NUMBER, fin IN NUMBER) RETURN SYS_REFCURSOR
AS
    v_cursor SYS_REFCURSOR;
BEGIN
    OPEN v_cursor FOR
        SELECT pays_nom, pays_iso FROM P09_PAYS WHERE pays_id BETWEEN deb AND fin;
    RETURN v_cursor;
END P09_VALEUR;

DECLARE
    c SYS_REFCURSOR;
    rec P09_PAYS%ROWTYPE;
BEGIN
    c := P09_VALEUR(0,5);
    LOOP
        FETCH c INTO rec.pays_nom, rec.pays_iso;
        EXIT WHEN c%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE('Pays: ' || rec.pays_nom || ', ISO: ' || rec.pays_iso);
    END LOOP;
    CLOSE c;
END;

--------------------------------------------
-- Procédure mettant en œuvre un curseur paramétrique.
-- Elle affiche toutes les émissions comprises entre deux années.
--------------------------------------------
CREATE OR REPLACE PROCEDURE P09_CURSEUR_EMISSION_SIMPLE(annee_min IN NUMBER, annee_max IN NUMBER)
AS
    CURSOR cur_emission IS
        SELECT emiss_nom, emiss_annee FROM P09_EMISSIONS
        WHERE emiss_annee BETWEEN annee_min AND annee_max;
BEGIN
    FOR rec IN cur_emission LOOP
        DBMS_OUTPUT.PUT_LINE('Emission: ' || rec.emiss_nom || ', Année: ' || rec.emiss_annee);
    END LOOP;
END P09_CURSEUR_EMISSION_SIMPLE;


BEGIN P09_CURSEUR_EMISSION_SIMPLE(1990,2010); END;