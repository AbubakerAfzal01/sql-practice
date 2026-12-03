-- Day 23 - Practical ERD: Extending the Hospital Schema - solutions (try first!)
-- Reset with Hospital-Database/01_schema.sql and 02_sample_data.sql before rerunning this migration.
USE HospitalDB;
GO

-- Task 1: Create the four new tables.
DROP TABLE IF EXISTS Admissions;
DROP TABLE IF EXISTS Nurses;
DROP TABLE IF EXISTS Medicines;
DROP TABLE IF EXISTS Rooms;
CREATE TABLE Rooms (RoomID INT IDENTITY(1,1) PRIMARY KEY, RoomNo VARCHAR(10) NOT NULL UNIQUE, Capacity INT NOT NULL CHECK (Capacity > 0), IsAvailable BIT NOT NULL DEFAULT 1);
CREATE TABLE Admissions (AdmissionID INT IDENTITY(1,1) PRIMARY KEY, PatientID INT NOT NULL REFERENCES Patients(PatientID), RoomID INT NOT NULL REFERENCES Rooms(RoomID), AdmitDate DATE NOT NULL, DischargeDate DATE NULL, CHECK (DischargeDate IS NULL OR DischargeDate >= AdmitDate));
CREATE TABLE Nurses (NurseID INT IDENTITY(1,1) PRIMARY KEY, FullName NVARCHAR(100) NOT NULL, DepartmentID INT NOT NULL REFERENCES Departments(DepartmentID));
CREATE TABLE Medicines (MedicineID INT IDENTITY(1,1) PRIMARY KEY, MedicineName NVARCHAR(80) NOT NULL UNIQUE, UnitPrice DECIMAL(8,2) NOT NULL CHECK (UnitPrice >= 0));
INSERT INTO Medicines (MedicineName, UnitPrice) VALUES
('Paracetamol',20), ('Amoxicillin',90), ('Ibuprofen',45),
('Omeprazole',35), ('Cetirizine',15), ('Atorvastatin',60);

-- Normalize existing prescription medicine text to a lookup FK.
ALTER TABLE Prescriptions ADD MedicineID INT NULL;
UPDATE pr
SET MedicineID = m.MedicineID
FROM Prescriptions pr
JOIN Medicines m ON m.MedicineName = pr.MedicineName;
ALTER TABLE Prescriptions ALTER COLUMN MedicineID INT NOT NULL;
ALTER TABLE Prescriptions ADD CONSTRAINT FK_Prescriptions_Medicines
    FOREIGN KEY (MedicineID) REFERENCES Medicines(MedicineID);
ALTER TABLE Prescriptions DROP COLUMN MedicineName;

-- Task 2: Insert a few rows into each new table.
INSERT INTO Rooms (RoomNo, Capacity) VALUES ('R101', 2), ('R102', 1), ('ICU1', 1);
INSERT INTO Nurses (FullName, DepartmentID) VALUES ('Nurse Rabia', 1), ('Nurse Sadia', 3);
INSERT INTO Admissions (PatientID, RoomID, AdmitDate) VALUES (1, 1, '2026-11-20'), (2, 3, '2026-11-25');

-- Task 3: Create a database diagram in SSMS with at least 10 tables and save a screenshot as erd-day23.png.
-- Learner deliverable: create and save erd-day23.png in this folder; this file does not include an SSMS screenshot.

-- Task 4: List all primary key / foreign key pairs of the schema.
SELECT fk.name AS FK, OBJECT_NAME(fk.parent_object_id) AS ChildTable, OBJECT_NAME(fk.referenced_object_id) AS ParentTable FROM sys.foreign_keys fk ORDER BY ChildTable;

-- Task 5: Count admissions per room, including rooms with zero admissions.
-- Expected: 3 rows for R101, R102, and ICU1; R102 has 0 admissions.
SELECT r.RoomNo, COUNT(a.AdmissionID) AS AdmissionCount
FROM Rooms r
LEFT JOIN Admissions a ON a.RoomID = r.RoomID
GROUP BY r.RoomID, r.RoomNo
ORDER BY r.RoomNo;
