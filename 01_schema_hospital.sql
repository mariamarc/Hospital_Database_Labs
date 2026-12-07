-- Parent tables

CREATE TABLE Doctori
(
    docID INT PRIMARY KEY IDENTITY,
    nume VARCHAR(100),
    prenume VARCHAR(100),
    telefon VARCHAR(15),
    email VARCHAR(50)
);

CREATE TABLE Pacienti
(
    pacID INT PRIMARY KEY IDENTITY,
    nume VARCHAR(100),
    prenume VARCHAR(100),
    cnp VARCHAR(13) UNIQUE,
    dataNasterii DATE
);

CREATE TABLE Sectii
(
    secID INT PRIMARY KEY IDENTITY,
    nume VARCHAR(100),
    etaj INT
);

CREATE TABLE Medicamente
(
    medID INT PRIMARY KEY IDENTITY,
    denumire VARCHAR(100),
    producator VARCHAR(100),
    formaFarmaceutica VARCHAR(100)
);

CREATE TABLE DispozitiveMedicale
(
    dispozitivID INT PRIMARY KEY IDENTITY,
    denumire VARCHAR(100),
    producator VARCHAR(100),
    serieModel VARCHAR(100)
);

-- Action / transactional tables

CREATE TABLE Programari
(
    pID INT PRIMARY KEY IDENTITY,
    docID INT FOREIGN KEY REFERENCES Doctori(docID),
    pacID INT FOREIGN KEY REFERENCES Pacienti(pacID),
    secID INT FOREIGN KEY REFERENCES Sectii(secID),
    dataProgramare DATE,
    oraProgramare TIME,
    status VARCHAR(20) -- (scheduled, completed, cancelled) [values in seed data: programat, finalizat, anulat]
);

CREATE TABLE Concedii
(
    concediuID INT PRIMARY KEY IDENTITY,
    docID INT FOREIGN KEY REFERENCES Doctori(docID),
    dataInceput DATE,
    dataSfarsit DATE,
    tipConcediu VARCHAR(100)
);

CREATE TABLE Retete
(
    retetaID INT PRIMARY KEY IDENTITY,
    docID INT FOREIGN KEY REFERENCES Doctori(docID),
    pacID INT FOREIGN KEY REFERENCES Pacienti(pacID),
    dataEmiterii DATETIME,
    diagnostic VARCHAR(100)
);

-- Junction / many-to-many tables

CREATE TABLE DoctoriSectii
(
    docID INT,
    secID INT,
    PRIMARY KEY (docID, secID), 
    FOREIGN KEY (docID) REFERENCES Doctori(docID),
    FOREIGN KEY (secID) REFERENCES Sectii(secID),
    dataAsocierii DATE,
    normaOre INT
);

CREATE TABLE ReteteMedicamente
(
    retetaID INT,
    medID INT,
    dozaj VARCHAR(100),
    cantitatePrescrisa INT,
    PRIMARY KEY (retetaID, medID), 
    FOREIGN KEY (retetaID) REFERENCES Retete(retetaID),
    FOREIGN KEY (medID) REFERENCES Medicamente(medID)
);

CREATE TABLE SectiiDispozitive
(
    sectiiDispozitiveID INT PRIMARY KEY IDENTITY,
    secID INT FOREIGN KEY REFERENCES Sectii(secID),
    dispozitivID INT FOREIGN KEY REFERENCES DispozitiveMedicale(dispozitivID),
    nrInventar VARCHAR(10) UNIQUE,
    dataAlocarii DATE
);