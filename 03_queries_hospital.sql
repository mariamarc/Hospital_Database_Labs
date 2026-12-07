-- QUERIES
USE Hospital;
GO
-- Requirements covered:
-- 5 queries using WHERE
-- 2 queries using DISTINCT
-- 3 queries using GROUP BY (2 of which also include HAVING)
-- 7 queries joining at least 3 tables
-- 2 queries traversing tables in a many-to-many relationship

-- 1. Retrieve details (doctor name, appointment date and time) for patient appointments
-- scheduled after 2023-11-10
SELECT pacient.nume as NumePacient, pacient.prenume as PrenumePacient, doctor.nume as NumeDoctor, doctor.prenume as PrenumeDoctor, programare.dataProgramare as DataProgramare, programare.oraProgramare as OraProgramare
FROM Pacienti pacient
INNER JOIN Programari programare ON programare.pacID = pacient.pacID
INNER JOIN Doctori doctor ON programare.docID = doctor.docID
WHERE programare.dataProgramare > '2023-11-10';

-- 2. Identify the doctor and appointment date/time for a department located on floor 2
SELECT doctor.nume as NumeDoctor, doctor.prenume as PrenumeDoctor, programare.dataProgramare as DataProgramare, programare.oraProgramare as OraProgramare, sectie.nume as NumeSectie
FROM Doctori doctor
INNER JOIN Programari programare ON programare.docID = doctor.docID
INNER JOIN Sectii sectie ON sectie.secID = programare.secID
WHERE sectie.etaj = 2;

-- 3. List doctors who work across multiple departments
SELECT doctor.nume as NumeDoctor, doctor.prenume as PrenumeDoctor, COUNT(doctorSectie.secID) as NrSectii
FROM Doctori doctor
INNER JOIN DoctoriSectii doctorSectie ON doctorSectie.docID = doctor.docID
INNER JOIN Sectii sectie ON sectie.secID = doctorSectie.secID
GROUP BY doctor.nume, doctor.prenume
HAVING COUNT(doctorSectie.secID) > 1;

-- 4. Show the number of medications each patient needs to buy
SELECT pacient.nume as NumePacient, pacient.prenume as PrenumePacient, COUNT(reteteMedicamente.medID) as NrMedicamente
FROM Pacienti pacient
INNER JOIN Retete reteta ON reteta.pacID = pacient.pacID
INNER JOIN ReteteMedicamente reteteMedicamente ON reteteMedicamente.retetaID = reteta.retetaID
INNER JOIN Medicamente medicament ON medicament.medID = reteteMedicamente.medID
GROUP BY pacient.nume, pacient.prenume;

-- 5. List distinct manufacturers of medical devices
-- located in the Neurology department
SELECT DISTINCT dispozitivMed.producator
FROM DispozitiveMedicale dispozitivMed
INNER JOIN SectiiDispozitive sectieDispozitiv ON sectieDispozitiv.dispozitivID = dispozitivMed.dispozitivID
INNER JOIN Sectii sectie ON sectieDispozitiv.secID = sectie.secID
WHERE sectie.nume = 'Neurologie';

-- 6. List patients who have appointments with doctors whose last name is 'Marc'
SELECT DISTINCT pacient.nume as NumePacient, pacient.prenume as PrenumePacient
FROM Pacienti pacient
INNER JOIN Programari programare ON programare.pacID = pacient.pacID
INNER JOIN Doctori doctor ON programare.docID = doctor.docID
WHERE doctor.nume = 'Marc';

-- 7. List patients who have more than one appointment in the same department
SELECT pacient.nume as NumePacient, pacient.prenume as PrenumePacient, COUNT(programare.pID) as NrProgramari, sectie.nume as NumeSectie
FROM Pacienti pacient
INNER JOIN Programari programare ON programare.pacID = pacient.pacID
INNER JOIN Sectii sectie ON programare.secID = sectie.secID
GROUP BY pacient.nume, pacient.prenume, sectie.nume
HAVING COUNT(programare.pID) > 1;

-- 8. List which patients cancelled scheduled appointments, along with the time and department
SELECT pacient.nume as NumePacient, pacient.prenume as PrenumePacient, sectie.nume as NumeSectie, programare.oraProgramare as OraProgramare
FROM Pacienti pacient
INNER JOIN Programari programare ON programare.pacID = pacient.pacID
INNER JOIN Sectii sectie ON sectie.secID = programare.secID
WHERE programare.[status] = 'anulat';

-- 9. List which doctors took vacation leave and have appointments after the leave ended
SELECT doctor.nume as NumeDoctor, doctor.prenume as PrenumeDoctor, concediu.dataInceput as DataInceputConcediu, concediu.dataSfarsit as DataSfarsitConcediu
FROM Doctori doctor
INNER JOIN Concedii concediu ON concediu.docID = doctor.docID
INNER JOIN Programari programare ON programare.docID = doctor.docID
WHERE concediu.tipConcediu = 'Odihna' AND programare.dataProgramare > concediu.dataSfarsit;

-- 10. Show prescriptions (diagnosis and issue date) written by a doctor for each patient
-- born after 1985-01-01
SELECT reteta.diagnostic, reteta.dataEmiterii, doctor.nume AS NumeDoctor, pacient.nume AS NumePacient, pacient.prenume as PrenumePacient, pacient.dataNasterii
FROM Retete reteta
JOIN Pacienti pacient ON reteta.pacID = pacient.pacID
JOIN Doctori doctor ON reteta.docID = doctor.docID
WHERE pacient.dataNasterii > '1985-01-01';