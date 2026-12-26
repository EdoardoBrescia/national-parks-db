-- =====================================================
-- ESEMPI DI OPERAZIONI DI TRIGGER
-- =====================================================

-- Funzione che ricalcola la valutazione media sull'inserimento, modifica o cancellazione di una valutazione per un itinerario
CREATE OR REPLACE FUNCTION update_valutazione_media()
RETURNS TRIGGER AS $$
DECLARE
    target_codparco INTEGER;
    target_nome VARCHAR(100);
    nuova_media NUMERIC(3,2);
BEGIN
    -- Ottiene l'itinerario da modificare
    IF TG_OP = 'DELETE' THEN
        target_codparco := OLD.codparco;
        target_nome := OLD.nome;
    ELSE
        target_codparco := NEW.codparco;
        target_nome := NEW.nome;
    END IF;
    
    -- Calcola la nuova valutazione media per l'itinerario
    SELECT COALESCE(AVG(valutazione), 0)
    INTO nuova_media
    FROM valutazioneitinerario
    WHERE codparco = target_codparco AND nome = target_nome;
    
    -- Aggiorna itinerario per l'itinerario
    UPDATE itinerario
    SET valutazionemedia = nuova_media
    WHERE codparco = target_codparco AND nome = target_nome;
    
    IF TG_OP = 'DELETE' THEN
        RETURN OLD;
    ELSE
        RETURN NEW;
    END IF;
END;
$$ LANGUAGE plpgsql;

DROP TRIGGER IF EXISTS trigger_update_valutazione_media ON valutazioneitinerario;

CREATE TRIGGER trigger_update_valutazione_media
    AFTER INSERT OR UPDATE OR DELETE
    ON valutazioneitinerario
    FOR EACH ROW
    EXECUTE FUNCTION update_valutazione_media();