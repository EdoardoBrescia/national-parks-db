-- =====================================================
-- ESEMPI DI OPERAZIONI DI CANCELLAZIONE
-- =====================================================

-- Cancellare una prenotazione specifica

DELETE FROM Prenotazione WHERE CodPrenotazione = 1;

-- Cancellare una persona specifica (con tutte le dipendenze)

DELETE FROM Presenza WHERE CF = 'VRDLGI85B45F205Z';
DELETE FROM Effettua WHERE CF = 'VRDLGI85B45F205Z';
DELETE FROM Persona WHERE CF = 'VRDLGI85B45F205Z';


-- =====================================================
-- ESEMPI DI OPERAZIONI DI MODIFICA
-- =====================================================

-- Modificare dati di una persona

UPDATE Persona 
SET Email = 'mario.rossi@email.com', 
    Username = 'mario_rossi'
WHERE CF = 'RSSMRA80A01H501U';


-- Modificare dati di un tour

UPDATE Tour 
SET TempoStimato = 240, 
    Difficolta = 4
WHERE Cod = 1;


-- Modificare una prenotazione

UPDATE Prenotazione 
SET NumeroOspiti = 5, 
    DataInizio = '2024-06-12', 
    DataFine = '2024-06-21'
WHERE Cod = 8;


-- Modificare dati di un parco

UPDATE Parco 
SET SuperficieTerrestre = 750.00, 
    SuperficieMarina = 5.0
WHERE CodiceIdentificativo = 1;


-- Abilitare/Disabilitare una guida

UPDATE Persona 
SET Abilitata = FALSE 
WHERE CF = 'RSSMRA80A01H501U' AND TipoPersona = 'Guida';


-- Modificare valutazioni

UPDATE ValutazioneGuida 
SET Valutazione = 1, 
    Commento = 'Guida non competente e poco disponibile'
WHERE CFTurista = 'VRDLGI85B45F205Z' AND CFGuida = 'RSSMRA80A01H501U';

