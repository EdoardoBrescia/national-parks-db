-- TipoPersona Table
CREATE TABLE TipoPersona (
    Nome VARCHAR(50) PRIMARY KEY
);

-- TipoParco Table
CREATE TABLE TipoParco (
    Nome VARCHAR(50) PRIMARY KEY,
    Descrizione VARCHAR(500)
);

-- Ente Table
CREATE TABLE Ente (
    Nome VARCHAR(100) PRIMARY KEY
);

-- Indirizzo Table
CREATE TABLE Indirizzo (
    Cod SERIAL PRIMARY KEY,
    CodComune INTEGER NOT NULL,
    CAP CHAR(5) NOT NULL,
    Via VARCHAR(100) NOT NULL,
    NumeroCivico VARCHAR(5) NOT NULL
    --FOREIGN KEY (CodComune) REFERENCES Comune(Cod)
);

-- Parco Table
CREATE TABLE Parco (
    CodiceIdentificativo SERIAL PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    CodRegione INTEGER NOT NULL,
    SuperficieTerrestre DECIMAL(10, 2),
    SuperficieMarina DECIMAL(10, 2),
    CostaKm DECIMAL(10, 2),
    Ente VARCHAR(100),
    CodIndirizzo INTEGER,
    TipoParco VARCHAR(50),
    FOREIGN KEY (Ente) REFERENCES Ente(Nome),
    FOREIGN KEY (CodIndirizzo) REFERENCES Indirizzo(Cod),
    FOREIGN KEY (TipoParco) REFERENCES TipoParco(Nome)
);

-- Persona Table
CREATE TABLE Persona (
    CF CHAR(16) PRIMARY KEY,
    Nome VARCHAR(50) NOT NULL,
    Cognome VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Username VARCHAR(50) UNIQUE NOT NULL,
    PWD CHAR(64) NOT NULL,
    Licenza BOOLEAN,
    Abilitata BOOLEAN,
    TipoContratto VARCHAR(50),
    AnnoAssunzione INTEGER,
    Cancellato BOOLEAN DEFAULT FALSE,
    TipoPersona VARCHAR(50) NOT NULL,
    CodParco INTEGER,
    FOREIGN KEY (TipoPersona) REFERENCES TipoPersona(Nome),
    FOREIGN KEY (CodParco) REFERENCES Parco(CodiceIdentificativo)
);

-- ValutazioneGuida Table
CREATE TABLE ValutazioneGuida (
    CFUser CHAR(16),
    CFGuida CHAR(16),
    Valutazione SMALLINT NOT NULL CHECK (Valutazione BETWEEN 1 AND 5),
    Commento VARCHAR(250),
    PRIMARY KEY (CFUser, CFGuida),
    FOREIGN KEY (CFUser) REFERENCES Persona(CF),
    FOREIGN KEY (CFGuida) REFERENCES Persona(CF)
);

-- TipoUtente Table
CREATE TABLE TipoUtente (
    Nome VARCHAR(50) PRIMARY KEY
);

-- Tour Table
CREATE TABLE Tour (
    Cod SERIAL PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    TempoStimato INTEGER, -- in minuti
    Difficolta SMALLINT CHECK (Difficolta BETWEEN 1 AND 5),
    ModalitaPercorrenza VARCHAR(50)
);

-- StrutturaRicettiva Table
CREATE TABLE StrutturaRicettiva (
    Cod SERIAL PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL,
    NumeroTelefono VARCHAR(20) NOT NULL,
    TrattamentiDisponibili INTEGER NOT NULL,
    ImpegniEcologici VARCHAR(500),
    CodIndirizzo INTEGER NOT NULL,
    FOREIGN KEY (CodIndirizzo) REFERENCES Indirizzo(Cod)
);

-- Prenotazione Table
CREATE TABLE Prenotazione (
    Cod SERIAL PRIMARY KEY,
    CodPagamento VARCHAR(50),
    NumeroOspiti INTEGER NOT NULL,
    DataInizio DATE NOT NULL,
    DataFine DATE NOT NULL,
    NumeroGiorni INTEGER GENERATED ALWAYS AS (datafine - datainizio) STORED, 
	--GENERATED ALWAYS AS (DATE_PART('day', DataFine - DataInizio)) STORED,
    Accettata BOOLEAN DEFAULT FALSE,
    TipoPrenotazione BOOLEAN NOT NULL,
    CodStruttura INTEGER,
    CodTour INTEGER,
    FOREIGN KEY (CodStruttura) REFERENCES StrutturaRicettiva(Cod),
    FOREIGN KEY (CodTour) REFERENCES Tour(Cod),
    CHECK (DataFine > DataInizio)
);

-- Effettua Table
CREATE TABLE Effettua (
    CF CHAR(16) NOT NULL,
    CodPrenotazione INTEGER NOT NULL,
    PRIMARY KEY (CF, CodPrenotazione),
    FOREIGN KEY (CF) REFERENCES Persona(CF),
    FOREIGN KEY (CodPrenotazione) REFERENCES Prenotazione(Cod)
);

-- StoricoTour Table
CREATE TABLE StoricoTour (
    Cod SERIAL PRIMARY KEY,
    OrarioEntrata TIMESTAMP NOT NULL,
    OrarioUscita TIMESTAMP,
    CodTour INTEGER NOT NULL,
    FOREIGN KEY (CodTour) REFERENCES Tour(Cod),
    CHECK (OrarioUscita IS NULL OR OrarioUscita > OrarioEntrata)
);

-- GuidaTour Table
CREATE TABLE GuidaTour (
    Cod SERIAL PRIMARY KEY,
    CodStoricoTour INTEGER NOT NULL,
    CF CHAR(16) NOT NULL,
    FOREIGN KEY (CodStoricoTour) REFERENCES StoricoTour(Cod),
    FOREIGN KEY (CF) REFERENCES Persona(CF)
);

-- Presenza Table
CREATE TABLE Presenza (
    CF CHAR(16),
    CodStoricoTour INTEGER,
    TipoUtente VARCHAR(50) NOT NULL,
    PRIMARY KEY (CF, CodStoricoTour),
    FOREIGN KEY (CF) REFERENCES Persona(CF),
    FOREIGN KEY (CodStoricoTour) REFERENCES StoricoTour(Cod),
    FOREIGN KEY (TipoUtente) REFERENCES TipoUtente(Nome)
);

-- Itinerario Table
CREATE TABLE Itinerario (
    CodParco INTEGER,
    Nome VARCHAR(100),
    NumDiKm DECIMAL(10, 2) NOT NULL,
    Segnaletica VARCHAR(50),
    PuntoPartenza VARCHAR(100) NOT NULL,
    ValutazioneMedia DECIMAL(3,2) NOT NULL,
    Destinazione VARCHAR(100) NOT NULL,
    PRIMARY KEY (CodParco, Nome),
    FOREIGN KEY (CodParco) REFERENCES Parco(CodiceIdentificativo)
);

-- Segue Table
CREATE TABLE Segue (
    CodTour INTEGER,
    CodParco INTEGER,
    Nome VARCHAR(100),
    PRIMARY KEY (CodTour, CodParco, Nome),
    FOREIGN KEY (CodTour) REFERENCES Tour(Cod),
    FOREIGN KEY (CodParco, Nome) REFERENCES Itinerario(CodParco, Nome)
);

-- ValutazioneItinerario Table
CREATE TABLE ValutazioneItinerario (
    Cod SERIAL PRIMARY KEY,
    Valutazione SMALLINT NOT NULL CHECK (Valutazione BETWEEN 1 AND 5),
    Commento VARCHAR(250),
    CodParco INTEGER NOT NULL,
    Nome VARCHAR(100) NOT NULL,
    CF CHAR(16) NOT NULL,
    FOREIGN KEY (CodParco, Nome) REFERENCES Itinerario(CodParco, Nome),
    FOREIGN KEY (CF) REFERENCES Persona(CF)
);

-- Abilita Table
CREATE TABLE Abilita (
    CodTour INTEGER,
    CF CHAR(16),
    PRIMARY KEY (CodTour, CF),
    FOREIGN KEY (CodTour) REFERENCES Tour(Cod),
    FOREIGN KEY (CF) REFERENCES Persona(CF)
);

-- Servizio Table
CREATE TABLE Servizio (
    Nome VARCHAR(100),
    CodStrutturaRicettiva INTEGER,
    Gruppi BOOLEAN DEFAULT FALSE,
    BreveDescrizione VARCHAR(500),
    Categoria VARCHAR(50),
    PRIMARY KEY (Nome, CodStrutturaRicettiva),
    FOREIGN KEY (CodStrutturaRicettiva) REFERENCES StrutturaRicettiva(Cod)
);

-- Certificazione Table
CREATE TABLE Certificazione (
    Nome VARCHAR(100) PRIMARY KEY
);

-- CertificaStruttura Table
CREATE TABLE CertificaStruttura (
    NomeCertificazione VARCHAR(100),
    CodStruttura INTEGER,
    PRIMARY KEY (NomeCertificazione, CodStruttura),
    FOREIGN KEY (NomeCertificazione) REFERENCES Certificazione(Nome),
    FOREIGN KEY (CodStruttura) REFERENCES StrutturaRicettiva(Cod)
);

-- CertificaParco Table
CREATE TABLE CertificaParco (
    NomeCertificazione VARCHAR(100),
    CodParco INTEGER,
    PRIMARY KEY (NomeCertificazione, CodParco),
    FOREIGN KEY (NomeCertificazione) REFERENCES Certificazione(Nome),
    FOREIGN KEY (CodParco) REFERENCES Parco(CodiceIdentificativo)
);

-- Provvedimento Table
CREATE TABLE Provvedimento (
    Nome VARCHAR(100),
    CodParco INTEGER,
    Data DATE NOT NULL,
    PRIMARY KEY (Nome, CodParco),
    FOREIGN KEY (CodParco) REFERENCES Parco(CodiceIdentificativo)
);

-- CentroVisita Table
CREATE TABLE CentroVisita (
    Cod SERIAL PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    Descrizione VARCHAR(500),
    Foto VARCHAR(100), -- Path della foto
    CodIndirizzo INTEGER NOT NULL,
    CodParco INTEGER NOT NULL,
    FOREIGN KEY (CodIndirizzo) REFERENCES Indirizzo(Cod),
    FOREIGN KEY (CodParco) REFERENCES Parco(CodiceIdentificativo)
);

-- PaginaBlog Table
CREATE TABLE PaginaBlog (
    Titolo VARCHAR(50),
    CodParco INTEGER,
    Descrizione TEXT,
    Data DATE NOT NULL,
    PathFoto VARCHAR(100),
    PRIMARY KEY (Titolo, CodParco),
    FOREIGN KEY (CodParco) REFERENCES Parco(CodiceIdentificativo)
);

-- TipoPeriodo Table
CREATE TABLE TipoPeriodo (
    Nome VARCHAR(50) PRIMARY KEY
);

-- Periodo Table
CREATE TABLE Periodo (
    Cod SERIAL PRIMARY KEY,
    DataInizio DATE NOT NULL,
    DataFine DATE,
    TipoPeriodo VARCHAR(50) NOT NULL,
    CodCentroVisita INTEGER,
    CodParco INTEGER,
    CodTour INTEGER,
    CodGuida CHAR(16),
    FOREIGN KEY (TipoPeriodo) REFERENCES TipoPeriodo(Nome),
    FOREIGN KEY (CodCentroVisita) REFERENCES CentroVisita(Cod),
    FOREIGN KEY (CodParco) REFERENCES Parco(CodiceIdentificativo),
    FOREIGN KEY (CodTour) REFERENCES Tour(Cod),
    FOREIGN KEY (CodGuida) REFERENCES Persona(CF),
    CHECK (DataFine IS NULL OR DataFine > DataInizio)
);

-- TipoGiorno Table
CREATE TABLE TipoGiorno (
    Numero INTEGER PRIMARY KEY CHECK(Numero BETWEEN 0 AND 6)
);

-- TipoEccezione Table
CREATE TABLE TipoEccezione (
    Cod SERIAL PRIMARY KEY,
    Data DATE NOT NULL,
    Descrizione VARCHAR(250)
);

-- BloccoOrario Table
CREATE TABLE BloccoOrario (
    Cod SERIAL PRIMARY KEY,
    OraInizio TIME NOT NULL,
    OraFine TIME NOT NULL,
    TipoBloccoOrario BOOLEAN,
    NumeroGiorno INTEGER,
    CodEccezione INTEGER,
    CodPeriodo INTEGER NOT NULL,
    FOREIGN KEY (NumeroGiorno) REFERENCES TipoGiorno(Numero),
    FOREIGN KEY (CodEccezione) REFERENCES TipoEccezione(Cod),
    FOREIGN KEY (CodPeriodo) REFERENCES Periodo(Cod),
    CHECK (OraFine > OraInizio)
);
