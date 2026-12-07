-- INSERT DATA into the HOSPITAL database
USE Hospital;
GO

-- Doctors
INSERT INTO Doctori(nume,prenume,telefon,email) VALUES
('Marc','Jessica','0745689008','marc.jessica@spital.com'),
('Merlusca', 'Mara', '0757821459', 'merlusca.mara@spital.com'),
('Marc','Maria','0757836814','marc.maria@spital.com'),
('Martita', 'Rares', '0756808924','martita.rares@spital.com');

-- Patients
INSERT INTO Pacienti(nume,prenume,cnp,dataNasterii) VALUES
('Vasile', 'Ion', '1800101123456', '1980-01-01'),
('Georgescu', 'Ana', '2900515123456', '1990-05-15'),
('Marin', 'Elena', '2751212123456', '1975-12-12'),
('Dumitrescu', 'Dan', '1951010123456', '1995-10-10');

-- Departments / Wards
INSERT INTO Sectii(nume, etaj) VALUES
('Cardiologie',3),
('Neurologie',4),
('Psihiatrie',5),
('Dermatologie',2),
('Pediatrie',2);

-- Medications
INSERT INTO Medicamente (denumire, producator, formaFarmaceutica) VALUES 
('Paracetamol', 'Zentiva', 'Comprimate'),
('Aspirina', 'Bayer', 'Comprimate'),
('Augmentin', 'GSK', 'Pulbere'),
('Nurofen', 'Reckitt', 'Sirop'),
('Algocalmin', 'Zentiva', 'Comprimate');

-- Medical devices
INSERT INTO DispozitiveMedicale (denumire, producator, serieModel) VALUES 
('Aparat EKG', 'Philips', 'EKG-2000'),
('Aparat RMN', 'Siemens', 'Magnetom S'),
('Ecograf', 'GE Healthcare', 'Logiq P9'),
('Aparat EEG', 'Bosch', 'EEG-2020');

-- Appointments
INSERT INTO Programari (docID, pacID, secID, dataProgramare, oraProgramare, status) VALUES 
(1, 1, 1, '2023-10-15', '09:00', 'finalizat'),  
(2, 2, 2, '2023-10-15', '10:00', 'finalizat'),  
(3, 3, 3, '2024-10-16', '11:00', 'programat'),  
(4, 4, 5, '2023-10-17', '09:30', 'anulat'),     
(1, 1, 1, '2024-11-20', '08:00', 'programat');

-- Leaves / Time off
INSERT INTO Concedii (docID, dataInceput, dataSfarsit, tipConcediu) VALUES 
(2, '2023-08-01', '2023-08-15', 'Odihna'),      
(4, '2023-12-20', '2023-12-31', 'Odihna');      

-- Prescriptions
INSERT INTO Retete (docID, pacID, dataEmiterii, diagnostic) VALUES 
(1, 1, '2023-10-15 09:30:00', 'Hipertensiune arteriala'), 
(2, 2, '2023-10-15 10:30:00', 'Migrena cronica'),      
(3, 3, '2023-10-16 11:30:00', 'Episod depresiv usor'),   
(4, 4, '2023-09-10 10:00:00', 'Infectie respiratorie');

INSERT INTO Retete(docID, pacID, dataEmiterii) VALUES
(1, 3, '2024-11-12 09:30:00');

-- Doctor-department assignments
INSERT INTO DoctoriSectii (docID, secID, dataAsocierii, normaOre) VALUES 
(1, 1, '2020-01-15', 40), 
(2, 2, '2019-03-10', 40), 
(3, 3, '2021-06-01', 40), 
(4, 5, '2022-09-01', 40), 
(2, 3, '2023-01-10', 20); 

-- Prescription-medication items
INSERT INTO ReteteMedicamente (retetaID, medID, dozaj, cantitatePrescrisa) VALUES 
(1, 2, '1 comprimat/zi', 30), 
(2, 5, 'la nevoie', 10),     
(4, 3, '1 la 12 ore', 14),    
(4, 4, '10ml la 8 ore', 1);  

-- Department-device allocations
INSERT INTO SectiiDispozitive (secID, dispozitivID, nrInventar, dataAlocarii) VALUES 
(1, 1, 'INV001', '2021-05-10'), 
(2, 2, 'INV002', '2020-11-20'), 
(2, 4, 'INV003', '2023-01-15'), 
(5, 3, 'INV004', '2022-02-15');