-- Ajout d'une colonne destinée à stocker la valeur totale d'une ligne de collection.
-- j'ai ajouter cette colonne pour avoir une information calculable (quantité × valeur faciale de la piece)
-- et donc elle est pas présente dans la table d'origine à l'etape 2.
-- Le Trigger Q1 mettra automatiquement à jour cette colonne à chaque insertion ou modification.
ALTER TABLE P09_COLLECTION
ADD COLUMN IF NOT EXISTS collect_val_tot NUMERIC(10,2);

-- ============================================================================
-- Question 1 :(PostgreSQL)
-- Donner un exemple de trigger déclenché pour chaque ligne éditée. Ce trigger pourra par
-- exemple renseigner une information calculable ou une table regroupant des informations
-- calculables.
-- ============================================================================

-- Suppression du trigger et de la fonction s'ils existent
DROP TRIGGER IF EXISTS P09_trg_collection_valeur ON P09_COLLECTION;
DROP FUNCTION IF EXISTS P09_trig_collection_valeur();

-- Fonction de trigger : calcule la valeur totale d'une ligne de collection
CREATE OR REPLACE FUNCTION P09_trig_collection_valeur()
RETURNS TRIGGER AS
$$
DECLARE
    v_piece_val_mon  P09_PIECE.piece_val_mon%TYPE;
BEGIN
    -- Récupérer la valeur monétaire de la pièce associée à la version
    SELECT pi.piece_val_mon
    INTO v_piece_val_mon
    FROM P09_VERSION v
    JOIN P09_PIECE pi ON pi.piece_id = v.piece_id
    WHERE v.vers_id = NEW.vers_id;

    -- Calcul de la valeur totale de la ligne
    NEW.collect_val_tot := NEW.collect_qtt * v_piece_val_mon;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Trigger row: mis à jour à chaque insertion ou modification
CREATE TRIGGER P09_trg_collection_valeur
BEFORE INSERT OR UPDATE ON P09_COLLECTION
FOR EACH ROW
EXECUTE FUNCTION P09_trig_collection_valeur();

-- ============================================================================
-- Question 2 :(PostgreSQL)
--  Trigger agissant une fois pour l'ensemble des lignes éditées.
-- ============================================================================

-- Suppression du trigger et de la fonction s'ils existent
DROP TRIGGER IF EXISTS P09_trg_collection_global ON P09_COLLECTION;
DROP FUNCTION IF EXISTS P09_trig_collection_global();

-- Table de synthese pour avoir la valeur totale par collectionneur
CREATE TABLE IF NOT EXISTS P09_Collection_Val_Global (
    collect_id INT PRIMARY KEY,
    val_totale_global NUMERIC(12,2) NOT NULL
);

CREATE OR REPLACE FUNCTION P09_trig_collection_global()
RETURNS TRIGGER AS
$$
BEGIN
    -- On vide la table de synthèse (intentionnel : recalcul complet)
    DELETE FROM P09_Collection_Val_Global WHERE 1=1;

    -- On la remplit avec les nouvelles valeurs globales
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