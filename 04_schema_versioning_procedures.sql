-- Stored Procedures & Schema Versioning
USE Hospital;
GO

-- 1.
-- Change the 'nume' column data type from VARCHAR to NVARCHAR in the Pacienti table
CREATE PROCEDURE modificaTipNumePacient
AS
BEGIN
ALTER TABLE Pacienti
ALTER COLUMN nume NVARCHAR(100)
PRINT 'Table column ~nume~ was updated to accept NVARCHAR(100) data'
END;

GO

-- Rollback / undo the 'nume' column change in the Pacienti table
CREATE PROCEDURE undoModificaTipNumePacient
AS
BEGIN
ALTER TABLE Pacienti
ALTER COLUMN nume VARCHAR(100)
PRINT 'Table column ~nume~ was reverted to accept VARCHAR(100) data'
END;

GO

-- 2.
-- Add a DEFAULT constraint for the 'diagnostic' column
-- in the Retete table
CREATE PROCEDURE adaugaConstrangereDiagnostic
AS
BEGIN
ALTER TABLE Retete
ADD CONSTRAINT dfDiagnostic DEFAULT 'Neidentificat' FOR diagnostic
PRINT 'Prescription diagnosis now defaults to Neidentificat'
END;

GO

-- Rollback / undo adding the DEFAULT constraint
CREATE PROCEDURE undoAdaugaConstrangereDiagnostic
AS
BEGIN
ALTER TABLE Retete
DROP CONSTRAINT dfDiagnostic 
PRINT 'Prescription diagnosis no longer has a default constraint'
END;

GO

-- 3.
-- Create the Camere (Rooms) table (a room belongs to one department; a department has multiple rooms)
CREATE PROCEDURE creareTabelaCamere
AS
BEGIN
CREATE TABLE Camere (
    cameraId INT PRIMARY KEY IDENTITY,
    nrCamera INT,
    secId INT FOREIGN KEY REFERENCES Sectii(secId)
)
PRINT 'Created the Camere table to store room information per department'
END;


GO

-- Drop the Camere table
CREATE OR ALTER PROCEDURE stergereTabelaCamera
AS
BEGIN
DROP TABLE IF EXISTS Camere 
PRINT 'Dropped the Camere table created by creareTabelaCamere'
END;

GO

-- 4.
-- Add a new 'capacitate' (capacity) column to the Camere table
CREATE PROCEDURE adaugaCapacitateCamere
AS
BEGIN
ALTER TABLE Camere
ADD capacitate INT
PRINT 'Successfully added the capacitate column to Camere'
END;

GO

-- Drop the 'capacitate' column
CREATE OR ALTER PROCEDURE undoAdaugaCapacitateCamere
AS
BEGIN
ALTER TABLE Camere
DROP COLUMN capacitate
PRINT 'Successfully removed the capacitate column from Camere'
END;

GO

-- 5.
-- Add a patient foreign key constraint to the Camere table
CREATE PROCEDURE adaugaCheieStrainaPacient
AS
BEGIN
ALTER TABLE Camere
ADD pacId INT 
ALTER TABLE Camere
ADD CONSTRAINT fk_pacId FOREIGN KEY (pacId) REFERENCES Pacienti(pacId)
PRINT 'Added patient foreign key constraint fk_pacId to Camere'
END;

GO
-- Drop the patient foreign key constraint from the Camere table
CREATE PROCEDURE undoAdaugaCheieStrainaPacient
AS
BEGIN
ALTER TABLE Camere
DROP CONSTRAINT fk_pacId
ALTER TABLE Camere
DROP COLUMN pacId
PRINT 'Removed patient foreign key constraint fk_pacId from Camere'
END;

GO

-- Define schema version tracking and create the Versiuni table
CREATE TABLE Versiuni(
    versiune INT
);

INSERT INTO Versiuni (versiune) VALUES (0); -- Current version before applying migrations

GO

-- Stored procedure to migrate the database schema to a target version
CREATE OR ALTER PROCEDURE GestiuneVersiuni @versiuneNoua INT
AS
BEGIN
DECLARE @versiuneCurenta INT 
IF @versiuneNoua < 0 OR @versiuneNoua > 5 
    BEGIN
    PRINT 'Invalid target version'
    RETURN
    END;

SELECT @versiuneCurenta = versiune FROM Versiuni
IF @versiuneCurenta = @versiuneNoua BEGIN
    PRINT 'Database is already at this version'
    RETURN
    END;

WHILE @versiuneCurenta < @versiuneNoua BEGIN
    SET @versiuneCurenta = @versiuneCurenta + 1
    IF @versiuneCurenta = 1 BEGIN
        EXEC modificaTipNumePacient
    END;

    IF @versiuneCurenta = 2 BEGIN
        EXEC adaugaConstrangereDiagnostic
    END;

    IF @versiuneCurenta = 3 BEGIN
        EXEC creareTabelaCamere
    END;

    IF @versiuneCurenta = 4 BEGIN
        EXEC adaugaCapacitateCamere
    END;

    IF @versiuneCurenta = 5 BEGIN
        EXEC adaugaCheieStrainaPacient
    END;
END;

WHILE @versiuneCurenta > @versiuneNoua BEGIN

    IF @versiuneCurenta = 1 BEGIN
        EXEC undoModificaTipNumePacient
    END;

    IF @versiuneCurenta = 2 BEGIN
        EXEC undoAdaugaConstrangereDiagnostic
    END;

    IF @versiuneCurenta = 3 BEGIN
        EXEC stergereTabelaCamera
    END;

    IF @versiuneCurenta = 4 BEGIN
        EXEC undoAdaugaCapacitateCamere
    END;

    IF @versiuneCurenta = 5 BEGIN
        EXEC undoAdaugaCheieStrainaPacient
    END;  

    SET @versiuneCurenta = @versiuneCurenta - 1

END;

UPDATE Versiuni SET versiune = @versiuneNoua;
PRINT 'Schema version updated successfully'

END;

GO

-- Example test calls
EXEC GestiuneVersiuni 11;

SELECT * FROM Versiuni;