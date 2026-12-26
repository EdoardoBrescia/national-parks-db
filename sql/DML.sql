-- TipoPersona Table Insert
INSERT INTO TipoPersona (Nome) VALUES ('Guida');
INSERT INTO TipoPersona (Nome) VALUES ('Utente');
INSERT INTO TipoPersona (Nome) VALUES ('GestoreParco');
INSERT INTO TipoPersona (Nome) VALUES ('Amministratore');

-- TipoParco Table Insert
INSERT INTO TipoParco (Nome, Descrizione) VALUES ('Nazionale', 'Parco di rilevanza nazionale con tutela della biodiversità');
INSERT INTO TipoParco (Nome, Descrizione) VALUES ('Regionale', 'Parco gestito a livello regionale con interesse naturalistico');
INSERT INTO TipoParco (Nome, Descrizione) VALUES ('Marino', 'Area protetta con habitat marini di particolare rilevanza');

-- Ente Table Insert
INSERT INTO Ente (Nome) VALUES ('Ministero dell''Ambiente');
INSERT INTO Ente (Nome) VALUES ('Regione Lombardia');
INSERT INTO Ente (Nome) VALUES ('Regione Toscana');
INSERT INTO Ente (Nome) VALUES ('Provincia Autonoma di Trento');

-- Indirizzo Table Insert
INSERT INTO Indirizzo (CodComune, CAP, Via, NumeroCivico) VALUES (1, '00100', 'Via Roma', '10');
INSERT INTO Indirizzo (CodComune, CAP, Via, NumeroCivico) VALUES (2, '20121', 'Via Garibaldi', '25');
INSERT INTO Indirizzo (CodComune, CAP, Via, NumeroCivico) VALUES (3, '50122', 'Viale dei Pini', '5');
INSERT INTO Indirizzo (CodComune, CAP, Via, NumeroCivico) VALUES (4, '38121', 'Via delle Dolomiti', '32');
INSERT INTO Indirizzo (CodComune, CAP, Via, NumeroCivico) VALUES (5, '16121', 'Via del Mare', '15');

-- Parco Table Insert
INSERT INTO Parco (Nome, CodRegione, SuperficieTerrestre, SuperficieMarina, CostaKm, Ente, CodIndirizzo, TipoParco) 
VALUES ('Parco Nazionale del Gran Paradiso', 1, 71000.50, 0.00, 0.00, 'Ministero dell''Ambiente', 1, 'Nazionale');
INSERT INTO Parco (Nome, CodRegione, SuperficieTerrestre, SuperficieMarina, CostaKm, Ente, CodIndirizzo, TipoParco) 
VALUES ('Parco Regionale delle Orobie', 3, 25000.75, 0.00, 0.00, 'Regione Lombardia', 2, 'Regionale');
INSERT INTO Parco (Nome, CodRegione, SuperficieTerrestre, SuperficieMarina, CostaKm, Ente, CodIndirizzo, TipoParco) 
VALUES ('Area Marina Protetta delle Cinque Terre', 7, 3500.25, 2800.50, 18.50, 'Ministero dell''Ambiente', 5, 'Marino');

-- Persona Table Insert
INSERT INTO Persona (CF, Nome, Cognome, Email, Username, PWD, Licenza, Abilitata, TipoContratto, AnnoAssunzione, TipoPersona, CodParco) 
VALUES ('RSSMRA80A01H501X', 'Mario', 'Rossi', 'mario.rossi@email.it', 'mario_r', 'a1b2c3d4e5f6g7h8i9j0k1l2m3n4o5p6q7r8s9t0u1v2w3x4y5z6a7b8c9d0e1f2', true, true, 'Indeterminato', 2015, 'Guida', 1);
INSERT INTO Persona (CF, Nome, Cognome, Email, Username, PWD, Licenza, Abilitata, TipoContratto, AnnoAssunzione, TipoPersona, CodParco) 
VALUES ('VRDLCA85M41F205Y', 'Luca', 'Verdi', 'luca.verdi@email.it', 'luca_v', 'f1e2d3c4b5a6z7y8x9w0v1u2t3s4r5q6p7o8n9m0l1k2j3i4h5g6f7e8d9c0b1a2', true, true, 'Determinato', 2020, 'Guida', 2);
INSERT INTO Persona (CF, Nome, Cognome, Email, Username, PWD, Licenza, Abilitata, TipoContratto, AnnoAssunzione, TipoPersona, CodParco) 
VALUES ('BNCRRT70E15H501Z', 'Roberto', 'Bianchi', 'roberto.bianchi@email.it', 'roberto_b', '1a2b3c4d5e6f7g8h9i0j1k2l3m4n5o6p7q8r9s0t1u2v3w4x5y6z7a8b9c0d1e2f', null, true, null, null, 'Utente', null);
INSERT INTO Persona (CF, Nome, Cognome, Email, Username, PWD, Licenza, Abilitata, TipoContratto, AnnoAssunzione, TipoPersona, CodParco) 
VALUES ('BRNNDA77H45F205W', 'Anna', 'Bruni', 'anna.bruni@email.it', 'anna_b', 'z1y2x3w4v5u6t7s8r9q0p1o2n3m4l5k6j7i8h9g0f1e2d3c4b5a6z7y8x9w0v1u2', null, true, 'Indeterminato', 2010, 'GestoreParco', 1);
INSERT INTO Persona (CF, Nome, Cognome, Email, Username, PWD, Licenza, Abilitata, TipoContratto, AnnoAssunzione, TipoPersona, CodParco) 
VALUES ('MRNGRG65A01H501V', 'Giorgio', 'Marini', 'giorgio.marini@email.it', 'giorgio_m', 'q1w2e3r4t5y6u7i8o9p0a1s2d3f4g5h6j7k8l9z0x1c2v3b4n5m6q7w8e9r0t1y2', null, true, null, 2005, 'Amministratore', null);

-- ValutazioneGuida Table Insert
INSERT INTO ValutazioneGuida (CFUser, CFGuida, Valutazione, Commento) 
VALUES ('BNCRRT70E15H501Z', 'RSSMRA80A01H501X', 5, 'Ottima esperienza, guida molto preparata e cordiale.');
INSERT INTO ValutazioneGuida (CFUser, CFGuida, Valutazione, Commento) 
VALUES ('BNCRRT70E15H501Z', 'VRDLCA85M41F205Y', 4, 'Esperienza positiva, tour ben strutturato.');
INSERT INTO ValutazioneGuida (CFUser, CFGuida, Valutazione, Commento) 
VALUES ('BRNNDA77H45F205W', 'RSSMRA80A01H501X', 4, 'Conoscenze naturalistiche approfondite.');

-- TipoUtente Table Insert
INSERT INTO TipoUtente (Nome) VALUES ('Senior');
INSERT INTO TipoUtente (Nome) VALUES ('Bambini');
INSERT INTO TipoUtente (Nome) VALUES ('Gruppi scolastici');
INSERT INTO TipoUtente (Nome) VALUES ('Altri gruppi');

-- Tour Table Insert
INSERT INTO Tour (Nome, TempoStimato, Difficolta, ModalitaPercorrenza) 
VALUES ('Tour del Gran Paradiso', 180, 3, 'A piedi');
INSERT INTO Tour (Nome, TempoStimato, Difficolta, ModalitaPercorrenza) 
VALUES ('Sentiero delle Marmotte', 120, 2, 'A piedi');
INSERT INTO Tour (Nome, TempoStimato, Difficolta, ModalitaPercorrenza) 
VALUES ('Giro delle Orobie', 300, 4, 'A piedi');
INSERT INTO Tour (Nome, TempoStimato, Difficolta, ModalitaPercorrenza) 
VALUES ('Tour Marino delle Cinque Terre', 150, 1, 'In barca');

-- StrutturaRicettiva Table Insert
INSERT INTO StrutturaRicettiva (Email, Nome, NumeroTelefono, TrattamentiDisponibili, ImpegniEcologici, CodIndirizzo) 
VALUES ('rifugio.paradiso@email.it', 'Rifugio Paradiso', '0123456789', 3, 'Energia solare, raccolta differenziata, prodotti a km 0', 1);
INSERT INTO StrutturaRicettiva (Email, Nome, NumeroTelefono, TrattamentiDisponibili, ImpegniEcologici, CodIndirizzo) 
VALUES ('hotel.natura@email.it', 'Hotel Natura', '9876543210', 2, 'Risparmio idrico, prodotti biologici', 3);
INSERT INTO StrutturaRicettiva (Email, Nome, NumeroTelefono, TrattamentiDisponibili, ImpegniEcologici, CodIndirizzo) 
VALUES ('b&b.mare@email.it', 'B&B Mare', '1234567890', 1, 'Plastica zero, mobilità sostenibile', 5);

-- Prenotazione Table Insert
INSERT INTO Prenotazione (CodPagamento, NumeroOspiti, DataInizio, DataFine, NumeroGiorni, Accettata, TipoPrenotazione, CodStruttura, CodTour) 
VALUES ('PAG12345', 2, '2025-06-15', '2025-06-20', 5, true, true, 1, null);
INSERT INTO Prenotazione (CodPagamento, NumeroOspiti, DataInizio, DataFine, NumeroGiorni, Accettata, TipoPrenotazione, CodStruttura, CodTour) 
VALUES ('PAG67890', 4, '2025-07-10', '2025-07-15', 5, true, true, 2, null);
INSERT INTO Prenotazione (CodPagamento, NumeroOspiti, DataInizio, DataFine, NumeroGiorni, Accettata, TipoPrenotazione, CodStruttura, CodTour) 
VALUES ('PAG54321', 3, '2025-06-18', '2025-06-19', 0, true, false, null, 1);
INSERT INTO Prenotazione (CodPagamento, NumeroOspiti, DataInizio, DataFine, NumeroGiorni, Accettata, TipoPrenotazione, CodStruttura, CodTour) 
VALUES ('PAG09876', 6, '2025-08-05', '2025-08-05', 0, false, false, null, 2);

-- Effettua Table Insert
INSERT INTO Effettua (CF, CodPrenotazione) VALUES ('BNCRRT70E15H501Z', 8);
INSERT INTO Effettua (CF, CodPrenotazione) VALUES ('BRNNDA77H45F205W', 9);
INSERT INTO Effettua (CF, CodPrenotazione) VALUES ('BNCRRT70E15H501Z', 10);
INSERT INTO Effettua (CF, CodPrenotazione) VALUES ('MRNGRG65A01H501V', 11);

-- StoricoTour Table Insert
INSERT INTO StoricoTour (OrarioEntrata, OrarioUscita, CodTour) 
VALUES ('2025-05-10 09:00:00', '2025-05-10 12:15:00', 1);
INSERT INTO StoricoTour (OrarioEntrata, OrarioUscita, CodTour) 
VALUES ('2025-05-15 14:30:00', '2025-05-15 17:00:00', 2);
INSERT INTO StoricoTour (OrarioEntrata, OrarioUscita, CodTour) 
VALUES ('2025-05-20 08:00:00', '2025-05-20 13:45:00', 3);
INSERT INTO StoricoTour (OrarioEntrata, OrarioUscita, CodTour) 
VALUES ('2025-05-25 10:00:00', null, 4);

-- GuidaTour Table Insert
INSERT INTO GuidaTour (CodStoricoTour, CF) VALUES (1, 'RSSMRA80A01H501X');
INSERT INTO GuidaTour (CodStoricoTour, CF) VALUES (2, 'VRDLCA85M41F205Y');
INSERT INTO GuidaTour (CodStoricoTour, CF) VALUES (3, 'RSSMRA80A01H501X');
INSERT INTO GuidaTour (CodStoricoTour, CF) VALUES (4, 'VRDLCA85M41F205Y');

-- Presenza Table Insert
INSERT INTO Presenza (CF, CodStoricoTour, TipoUtente) 
VALUES ('BNCRRT70E15H501Z', 1, 'Senior');
INSERT INTO Presenza (CF, CodStoricoTour, TipoUtente) 
VALUES ('BRNNDA77H45F205W', 2, 'Bambini');
INSERT INTO Presenza (CF, CodStoricoTour, TipoUtente) 
VALUES ('MRNGRG65A01H501V', 3, 'Gruppi scolastici');

-- Itinerario Table Insert
INSERT INTO Itinerario (CodParco, Nome, NumDiKm, Segnaletica, PuntoPartenza, ValutazioneMedia, Destinazione) 
VALUES (1, 'Sentiero dell''Aquila', 8.5, 'Rossa', 'Centro Visite Paradiso', 4.7, 'Rifugio Alpe');
INSERT INTO Itinerario (CodParco, Nome, NumDiKm, Segnaletica, PuntoPartenza, ValutazioneMedia, Destinazione) 
VALUES (1, 'Percorso delle Cascate', 5.2, 'Blu', 'Parcheggio Nord', 4.3, 'Cascata Grande');
INSERT INTO Itinerario (CodParco, Nome, NumDiKm, Segnaletica, PuntoPartenza, ValutazioneMedia, Destinazione) 
VALUES (2, 'Sentiero dei Laghi', 12.0, 'Verde', 'Rifugio Monte Bianco', 4.8, 'Lago Azzurro');
INSERT INTO Itinerario (CodParco, Nome, NumDiKm, Segnaletica, PuntoPartenza, ValutazioneMedia, Destinazione) 
VALUES (3, 'Via del Mare', 3.5, 'Gialla', 'Porto Turistico', 4.5, 'Cala Nascosta');

-- Segue Table Insert
INSERT INTO Segue (CodTour, CodParco, Nome) VALUES (1, 1, 'Sentiero dell''Aquila');
INSERT INTO Segue (CodTour, CodParco, Nome) VALUES (1, 1, 'Percorso delle Cascate');
INSERT INTO Segue (CodTour, CodParco, Nome) VALUES (2, 1, 'Percorso delle Cascate');
INSERT INTO Segue (CodTour, CodParco, Nome) VALUES (3, 2, 'Sentiero dei Laghi');
INSERT INTO Segue (CodTour, CodParco, Nome) VALUES (4, 3, 'Via del Mare');

-- ValutazioneItinerario Table Insert
INSERT INTO ValutazioneItinerario (Valutazione, Commento, CodParco, Nome, CF) 
VALUES (5, 'Panorama spettacolare, percorso ben segnalato', 1, 'Sentiero dell''Aquila', 'BNCRRT70E15H501Z');
INSERT INTO ValutazioneItinerario (Valutazione, Commento, CodParco, Nome, CF) 
VALUES (4, 'Bella escursione, un po'' impegnativa', 1, 'Sentiero dell''Aquila', 'BRNNDA77H45F205W');
INSERT INTO ValutazioneItinerario (Valutazione, Commento, CodParco, Nome, CF) 
VALUES (5, 'Percorso facile e adatto a tutti', 1, 'Percorso delle Cascate', 'BNCRRT70E15H501Z');
INSERT INTO ValutazioneItinerario (Valutazione, Commento, CodParco, Nome, CF) 
VALUES (5, 'Vista mozzafiato sul mare', 3, 'Via del Mare', 'MRNGRG65A01H501V');

-- Abilita Table Insert
INSERT INTO Abilita (CodTour, CF) VALUES (1, 'RSSMRA80A01H501X');
INSERT INTO Abilita (CodTour, CF) VALUES (2, 'RSSMRA80A01H501X');
INSERT INTO Abilita (CodTour, CF) VALUES (2, 'VRDLCA85M41F205Y');
INSERT INTO Abilita (CodTour, CF) VALUES (3, 'VRDLCA85M41F205Y');
INSERT INTO Abilita (CodTour, CF) VALUES (4, 'VRDLCA85M41F205Y');

-- Servizio Table Insert
INSERT INTO Servizio (Nome, CodStrutturaRicettiva, Gruppi, BreveDescrizione, Categoria) 
VALUES ('Colazione Biologica', 1, true, 'Colazione con prodotti biologici locali', 'Ristorazione');
INSERT INTO Servizio (Nome, CodStrutturaRicettiva, Gruppi, BreveDescrizione, Categoria) 
VALUES ('Wi-Fi Gratuito', 1, true, 'Connessione internet in tutte le aree comuni', 'Tecnologia');
INSERT INTO Servizio (Nome, CodStrutturaRicettiva, Gruppi, BreveDescrizione, Categoria) 
VALUES ('Noleggio Mountain Bike', 2, true, 'Noleggio bici per escursioni', 'Sport');
INSERT INTO Servizio (Nome, CodStrutturaRicettiva, Gruppi, BreveDescrizione, Categoria) 
VALUES ('Escursioni Guidate', 2, true, 'Escursioni con guide esperte del parco', 'Attività');
INSERT INTO Servizio (Nome, CodStrutturaRicettiva, Gruppi, BreveDescrizione, Categoria) 
VALUES ('Corsi di Snorkeling', 3, false, 'Lezioni di snorkeling per principianti', 'Sport');

-- Certificazione Table Insert
INSERT INTO Certificazione (Nome) VALUES ('Ecolabel');
INSERT INTO Certificazione (Nome) VALUES ('ISO 14001');
INSERT INTO Certificazione (Nome) VALUES ('UNESCO');
INSERT INTO Certificazione (Nome) VALUES ('Bandiera Blu');
INSERT INTO Certificazione (Nome) VALUES ('EMAS');

-- CertificaStruttura Table Insert
INSERT INTO CertificaStruttura (NomeCertificazione, CodStruttura) VALUES ('Ecolabel', 1);
INSERT INTO CertificaStruttura (NomeCertificazione, CodStruttura) VALUES ('ISO 14001', 1);
INSERT INTO CertificaStruttura (NomeCertificazione, CodStruttura) VALUES ('Ecolabel', 2);
INSERT INTO CertificaStruttura (NomeCertificazione, CodStruttura) VALUES ('Bandiera Blu', 3);

-- CertificaParco Table Insert
INSERT INTO CertificaParco (NomeCertificazione, CodParco) VALUES ('UNESCO', 1);
INSERT INTO CertificaParco (NomeCertificazione, CodParco) VALUES ('ISO 14001', 1);
INSERT INTO CertificaParco (NomeCertificazione, CodParco) VALUES ('EMAS', 2);
INSERT INTO CertificaParco (NomeCertificazione, CodParco) VALUES ('UNESCO', 3);
INSERT INTO CertificaParco (NomeCertificazione, CodParco) VALUES ('Bandiera Blu', 3);

-- Provvedimento Table Insert
INSERT INTO Provvedimento (Nome, CodParco, Data) 
VALUES ('Divieto di Accesso Zone A', 1, '2025-01-15');
INSERT INTO Provvedimento (Nome, CodParco, Data) 
VALUES ('Limitazione Pesca', 3, '2025-03-01');
INSERT INTO Provvedimento (Nome, CodParco, Data) 
VALUES ('Chiusura Sentiero Est', 2, '2025-04-10');
INSERT INTO Provvedimento (Nome, CodParco, Data) 
VALUES ('Regolamentazione Campeggio', 1, '2025-02-20');

-- CentroVisita Table Insert
INSERT INTO CentroVisita (Nome, Descrizione, Foto, CodIndirizzo, CodParco) 
VALUES ('Centro Visite Gran Paradiso', 'Centro informazioni con museo naturalistico', 'foto_centro_paradiso.jpg', 1, 1);
INSERT INTO CentroVisita (Nome, Descrizione, Foto, CodIndirizzo, CodParco) 
VALUES ('InfoPoint Orobie', 'Punto informativo con bookshop', 'foto_infopoint_orobie.jpg', 2, 2);
INSERT INTO CentroVisita (Nome, Descrizione, Foto, CodIndirizzo, CodParco) 
VALUES ('Centro Marine', 'Centro visite con acquario', 'foto_centro_marine.jpg', 5, 3);

-- PaginaBlog Table Insert
INSERT INTO PaginaBlog (Titolo, CodParco, Descrizione, Data, PathFoto) 
VALUES ('Avvistamento Stambecchi', 1, 'Report sull''avvistamento di un gruppo di stambecchi nella zona del Gran Paradiso. Si tratta di una delle più grandi colonie osservate negli ultimi anni.', '2025-04-15', 'foto_stambecchi.jpg');
INSERT INTO PaginaBlog (Titolo, CodParco, Descrizione, Data, PathFoto) 
VALUES ('Nuova Specie Marina', 3, 'Scoperta di una rara specie di corallo nell''area marina protetta. I biologi stanno studiando questo importante ritrovamento.', '2025-03-20', 'foto_corallo.jpg');
INSERT INTO PaginaBlog (Titolo, CodParco, Descrizione, Data, PathFoto) 
VALUES ('Sentiero Ristrutturato', 2, 'Completata la ristrutturazione del sentiero principale del parco. Ora è accessibile anche a persone con difficoltà motorie.', '2025-05-05', 'foto_sentiero.jpg');
INSERT INTO PaginaBlog (Titolo, CodParco, Descrizione, Data, PathFoto) 
VALUES ('Evento Astronomico', 1, 'Il prossimo mese si terrà una serata di osservazione astronomica nel parco. Partecipazione gratuita con prenotazione.', '2025-05-10', 'foto_astronomia.jpg');

-- TipoPeriodo Table Insert
INSERT INTO TipoPeriodo (Nome) VALUES ('Tour');
INSERT INTO TipoPeriodo (Nome) VALUES ('Guida');
INSERT INTO TipoPeriodo (Nome) VALUES ('CentroVisita');
INSERT INTO TipoPeriodo (Nome) VALUES ('Parco');

-- Periodo Table Insert
INSERT INTO Periodo (DataInizio, DataFine, TipoPeriodo, CodCentroVisita, CodParco, CodTour, CodGuida) 
VALUES ('2025-05-01', '2025-09-30', 'CentroVisita', 1, null, null, null);
INSERT INTO Periodo (DataInizio, DataFine, TipoPeriodo, CodCentroVisita, CodParco, CodTour, CodGuida) 
VALUES ('2025-06-01', '2025-08-31', 'Tour', null, null, 1, null);
INSERT INTO Periodo (DataInizio, DataFine, TipoPeriodo, CodCentroVisita, CodParco, CodTour, CodGuida) 
VALUES ('2025-06-15', '2025-09-15', 'Guida', null, null, null, 'RSSMRA80A01H501X');
INSERT INTO Periodo (DataInizio, DataFine, TipoPeriodo, CodCentroVisita, CodParco, CodTour, CodGuida) 
VALUES ('2025-07-01', '2025-08-31', 'Guida', null, null, null, 'VRDLCA85M41F205Y');
INSERT INTO Periodo (DataInizio, DataFine, TipoPeriodo, CodCentroVisita, CodParco, CodTour, CodGuida) 
VALUES ('2025-01-01', '2025-12-31', 'Parco', null, 1, null, null);
INSERT INTO Periodo (DataInizio, DataFine, TipoPeriodo, CodCentroVisita, CodParco, CodTour, CodGuida) 
VALUES ('2025-01-01', null, 'Parco', null, 3, null, null);

-- TipoGiorno Table Insert
INSERT INTO TipoGiorno (Numero) VALUES (0); -- Lunedì
INSERT INTO TipoGiorno (Numero) VALUES (1); -- Martedì
INSERT INTO TipoGiorno (Numero) VALUES (2); -- Mercoledì
INSERT INTO TipoGiorno (Numero) VALUES (3); -- Giovedì
INSERT INTO TipoGiorno (Numero) VALUES (4); -- Venerdì
INSERT INTO TipoGiorno (Numero) VALUES (5); -- Sabato
INSERT INTO TipoGiorno (Numero) VALUES (6); -- Domenica

-- TipoEccezione Table Insert
INSERT INTO TipoEccezione (Data, Descrizione) 
VALUES ('2025-06-02', 'Festa della Repubblica');
INSERT INTO TipoEccezione (Data, Descrizione) 
VALUES ('2025-08-15', 'Ferragosto');
INSERT INTO TipoEccezione (Data, Descrizione) 
VALUES ('2025-12-25', 'Natale');
INSERT INTO TipoEccezione (Data, Descrizione) 
VALUES ('2025-05-25', 'Evento speciale nel parco');

-- BloccoOrario Table Insert
INSERT INTO BloccoOrario (OraInizio, OraFine, TipoBloccoOrario, NumeroGiorno, CodEccezione, CodPeriodo) 
VALUES ('09:00:00', '17:00:00', true, 0, null, 1);
INSERT INTO BloccoOrario (OraInizio, OraFine, TipoBloccoOrario, NumeroGiorno, CodEccezione, CodPeriodo) 
VALUES ('09:00:00', '17:00:00', true, 1, null, 1);
INSERT INTO BloccoOrario (OraInizio, OraFine, TipoBloccoOrario, NumeroGiorno, CodEccezione, CodPeriodo) 
VALUES ('09:00:00', '17:00:00', true, 2, null, 1);
INSERT INTO BloccoOrario (OraInizio, OraFine, TipoBloccoOrario, NumeroGiorno, CodEccezione, CodPeriodo) 
VALUES ('09:00:00', '17:00:00', true, 3, null, 1);
INSERT INTO BloccoOrario (OraInizio, OraFine, TipoBloccoOrario, NumeroGiorno, CodEccezione, CodPeriodo) 
VALUES ('09:00:00', '17:00:00', true, 4, null, 1);
INSERT INTO BloccoOrario (OraInizio, OraFine, TipoBloccoOrario, NumeroGiorno, CodEccezione, CodPeriodo) 
VALUES ('10:00:00', '18:00:00', true, 5, null, 1);
INSERT INTO BloccoOrario (OraInizio, OraFine, TipoBloccoOrario, NumeroGiorno, CodEccezione, CodPeriodo) 
VALUES ('10:00:00', '16:00:00', true, 6, null, 1);
INSERT INTO BloccoOrario (OraInizio, OraFine, TipoBloccoOrario, CodEccezione, CodPeriodo) 
VALUES ('10:00:00', '14:00:00', true, 1, 2);
INSERT INTO BloccoOrario (OraInizio, OraFine, TipoBloccoOrario, NumeroGiorno, CodEccezione, CodPeriodo) 
VALUES ('09:00:00', '13:00:00', true, null, 1, 1);
INSERT INTO BloccoOrario (OraInizio, OraFine, TipoBloccoOrario, NumeroGiorno, CodEccezione, CodPeriodo) 
VALUES ('08:00:00', '12:00:00', true, 0, null, 2);
INSERT INTO BloccoOrario (OraInizio, OraFine, TipoBloccoOrario, NumeroGiorno, CodEccezione, CodPeriodo) 
VALUES ('14:00:00', '18:00:00', true, 2, null, 2);
INSERT INTO BloccoOrario (OraInizio, OraFine, TipoBloccoOrario, NumeroGiorno, CodEccezione, CodPeriodo) 
VALUES ('09:00:00', '17:00:00', true, 4, null, 5);
INSERT INTO BloccoOrario (OraInizio, OraFine, TipoBloccoOrario, NumeroGiorno, CodEccezione, CodPeriodo) 
VALUES ('09:00:00', '18:00:00', true, 5, null, 5);