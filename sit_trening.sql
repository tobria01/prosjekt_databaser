CREATE TABLE Treningsenter (
    Navn varchar(50) NOT NULL,
    Gateadresse varchar(100) NOT NULL,
    PRIMARY KEY(Navn)
);
CREATE TABLE Fasilitet (
    Navn varchar(50) NOT NULL,
    Beskrivelse varchar(50),
    PRIMARY KEY(Navn)
);
CREATE TABLE Bemanning (
    TreningsenterNavn varchar(50) NOT NULL,
    Ukedag char(3) NOT NULL,
    BemannetFra TIME NOT NULL, 
    BemannetTil TIME NOT NULL,
    PRIMARY KEY(TreningsenterNavn, Ukedag, BemannetFra),
    FOREIGN KEY (TreningsenterNavn) 
        REFERENCES Treningsenter(Navn) 
        ON DELETE CASCADE,
    CHECK (BemannetFra < BemannetTil) 
);
CREATE TABLE "Åpningstider" (
    TreningsenterNavn varchar(50) NOT NULL,
    Ukedag char(3) NOT NULL,
    Åpner TIME NOT NULL, 
    Stenger TIME NOT NULL,
    PRIMARY KEY(TreningsenterNavn, Ukedag),
    FOREIGN KEY (TreningsenterNavn) 
        REFERENCES Treningsenter(Navn) 
        ON DELETE CASCADE,
    CHECK (Åpner < Stenger)
);
CREATE TABLE Sal (
    TreningsenterNavn varchar(50) NOT NULL,
    SalNr INT NOT NULL,
    Kapasitet INT NOT NULL, 
    Saltype varchar(20),
    PRIMARY KEY(TreningsenterNavn, SalNr),
    FOREIGN KEY (TreningsenterNavn) 
        REFERENCES Treningsenter(Navn) 
        ON DELETE CASCADE,
    CHECK (Kapasitet > 0)
);
CREATE TABLE Idrettslag (
    IdrettslagsId varchar(5) NOT NULL,
    Navn varchar(50) NOT NULL,
    PRIMARY KEY(IdrettslagsId)
); 
CREATE TABLE Reservasjon (
    ReservasjonsId varchar(5) NOT NULL,
    IdrettslagsId varchar(5) NOT NULL,
    StartTid DATETIME NOT NULL,
    SluttTid DATETIME NOT NULL,
    TreningsenterNavn varchar(50) NOT NULL,
    SalNr INT NOT NULL,
    PRIMARY KEY (ReservasjonsId),
    FOREIGN KEY (IdrettslagsId) 
        REFERENCES Idrettslag(IdrettslagsId)
        ON DELETE CASCADE,
    FOREIGN KEY (TreningsenterNavn, SalNr) 
        REFERENCES Sal(TreningsenterNavn, SalNr),
    CHECK (StartTid < SluttTid)
);
CREATE TABLE Bruker (
    BrukerId varchar(5) NOT NULL,
    Navn varchar(50) NOT NULL,
    Epost varchar(50) NOT NULL UNIQUE,
    MobilNr varchar(15) NOT NULL UNIQUE,
    RegistrertDato DATE NOT NULL,
    PRIMARY KEY(BrukerId)
);
CREATE TABLE Aktivitetstype (
    AktivitetstypeId varchar(5) NOT NULL,
    Navn varchar(50) NOT NULL,
    Kategori varchar(10) NOT NULL,
    Beskrivelse varchar(100) NOT NULL,
    PRIMARY KEY(AktivitetstypeId)
);
CREATE TABLE Gruppetime (
    GruppetimeId varchar(5) NOT NULL,
    AktivitetstypeId varchar(5) NOT NULL,
    StartTid DATETIME NOT NULL,
    SluttTid DATETIME NOT NULL,
    PublisertTid DATETIME NOT NULL,
    TreningsenterNavn varchar(50) NOT NULL,
    SalNr INT NOT NULL,
    PRIMARY KEY (GruppetimeId),
    FOREIGN KEY (AktivitetstypeId)
        REFERENCES Aktivitetstype(AktivitetstypeId),
    FOREIGN KEY (TreningsenterNavn, SalNr)
        REFERENCES Sal(TreningsenterNavn, SalNr)
        ON DELETE CASCADE,
    CHECK (StartTid < SluttTid),
    CHECK (PublisertTid < StartTid)
);
CREATE TABLE Booking (
    BookingId varchar(5) NOT NULL,
    TidBooket DATETIME NOT NULL,
    TidMøtt DATETIME,
    TidAvbestilt DATETIME,
    GruppetimeId varchar(5) NOT NULL,
    BrukerId varchar(5) NOT NULL,
    PRIMARY KEY (BookingId),
    FOREIGN KEY (GruppetimeId) 
        REFERENCES Gruppetime(GruppetimeId),
    FOREIGN KEY (BrukerId) 
        REFERENCES Bruker(BrukerId) 
        ON DELETE CASCADE,
    UNIQUE (BrukerId, GruppetimeId)
);
CREATE TABLE Prikk (
    PrikkId varchar(5) NOT NULL,
    Dato DATE NOT NULL,
    Begrunnelse varchar(100),
    BookingId varchar(5) NOT NULL,
    BrukerId varchar(5) NOT NULL,
    PRIMARY KEY (PrikkId),
    FOREIGN KEY (BookingId) 
        REFERENCES Booking(BookingId) 
        ON DELETE CASCADE,
    FOREIGN KEY (BrukerId) 
        REFERENCES Bruker(BrukerId) 
        ON DELETE CASCADE,
    UNIQUE (BookingId)
);
CREATE TABLE Instruktør (
    InstruktørId varchar(5) NOT NULL,
    Fornavn varchar(25) NOT NULL,
    PRIMARY KEY(InstruktørId)
);
CREATE TABLE Tredemølle (
    TredemølleNr INT NOT NULL,
    TreningsenterNavn varchar(50) NOT NULL,
    SalNr INT NOT NULL,
    Produsent varchar(30) NOT NULL,
    MaksHastighet DECIMAL,
    MaksStigning DECIMAL,
    PRIMARY KEY (TredemølleNr, TreningsenterNavn, SalNr),
    FOREIGN KEY (TreningsenterNavn, SalNr)
        REFERENCES Sal(TreningsenterNavn, SalNr)
        ON DELETE CASCADE,
    CHECK (MaksHastighet > 0),
    CHECK (MaksStigning >= 0)
);
CREATE TABLE Sykkel (
    SykkelNr INT NOT NULL,
    BodybikeBluetooth BOOLEAN NOT NULL DEFAULT 0,
    TreningsenterNavn varchar(50) NOT NULL,
    SalNr INT NOT NULL,
    PRIMARY KEY(SykkelNr, TreningsenterNavn, SalNr),
    FOREIGN KEY (TreningsenterNavn, SalNr) 
        REFERENCES Sal(TreningsenterNavn, SalNr)
        ON DELETE CASCADE
);
CREATE TABLE Tilbyr (
    FasilitetNavn varchar(50) NOT NULL,
    TreningsenterNavn varchar(50) NOT NULL,
    PRIMARY KEY (FasilitetNavn, TreningsenterNavn),
    FOREIGN KEY (FasilitetNavn) 
        REFERENCES Fasilitet(Navn)
        ON DELETE CASCADE,
    FOREIGN KEY (TreningsenterNavn) 
        REFERENCES Treningsenter(Navn)
        ON DELETE CASCADE
);
CREATE TABLE TilgangTilSenter (
    TreningsenterNavn varchar(50) NOT NULL,
    BrukerId varchar(5) NOT NULL,
    InnsjekksTid DATETIME,
    PRIMARY KEY (TreningsenterNavn, BrukerId),
    FOREIGN KEY (TreningsenterNavn) 
        REFERENCES Treningsenter(Navn)
        ON DELETE CASCADE,
    FOREIGN KEY (BrukerId) 
        REFERENCES Bruker(BrukerId)
        ON DELETE CASCADE
);
CREATE TABLE MedlemAv (
    BrukerId varchar(5) NOT NULL,
    IdrettslagsId varchar(5) NOT NULL,
    PRIMARY KEY (BrukerId, IdrettslagsId),
    FOREIGN KEY (BrukerId) 
        REFERENCES Bruker(BrukerId)
        ON DELETE CASCADE,
    FOREIGN KEY (IdrettslagsId) 
        REFERENCES Idrettslag(IdrettslagsId)
        ON DELETE CASCADE
);
CREATE TABLE LedesAv (
    InstruktørId varchar(5) NOT NULL,
    GruppetimeId varchar(5) NOT NULL,
    PRIMARY KEY (InstruktørId, GruppetimeId),
    FOREIGN KEY (InstruktørId) 
        REFERENCES Instruktør(InstruktørId)
        ON DELETE CASCADE,
    FOREIGN KEY (GruppetimeId) 
        REFERENCES Gruppetime(GruppetimeId)
        ON DELETE CASCADE
);

-- Triggere for å sikre at bemanning er innenfor åpningstider til senteret
CREATE TRIGGER trg_bemanning_within_opening_ins
BEFORE INSERT ON "Bemanning"
FOR EACH ROW
WHEN NOT EXISTS (
  SELECT 1
  FROM "Åpningstider" å
  WHERE å."TreningsenterNavn" = NEW."TreningsenterNavn"
    AND å."Ukedag" = NEW."Ukedag"
    AND å."Åpner" <= NEW."BemannetFra"
    AND å."Stenger" >= NEW."BemannetTil"
)
BEGIN
  SELECT RAISE(ABORT, 'Bemanning ligger utenfor alle åpningstider for senter/ukedag');
END;

CREATE TRIGGER IF NOT EXISTS trg_bemanning_within_opening_upd
BEFORE UPDATE ON "Bemanning"
FOR EACH ROW
WHEN NOT EXISTS (
  SELECT 1
  FROM "Åpningstider" å
  WHERE å."TreningsenterNavn" = NEW."TreningsenterNavn"
    AND å."Ukedag" = NEW."Ukedag"
    AND å."Åpner" <= NEW."BemannetFra"
    AND å."Stenger" >= NEW."BemannetTil"
)
BEGIN
  SELECT RAISE(ABORT, 'Bemanning ligger utenfor alle åpningstider for senter/ukedag');
END;