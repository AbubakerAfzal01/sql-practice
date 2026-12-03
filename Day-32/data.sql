-- Day 32 capstone deterministic seed data.
-- Run after Day-31/schema.sql against an empty HospitalDB.
USE HospitalDB;
GO

INSERT INTO Departments (DepartmentName) VALUES
('Cardiology'), ('Neurology'), ('Pediatrics'),
('Orthopedics'), ('General Medicine'), ('Radiology');

INSERT INTO Doctors (FullName, Specialization, DepartmentID, Salary, HireDate, SupervisorID) VALUES
('Dr. Ahmed Khan','Cardiologist',1,320000,'2012-03-15',NULL),
('Dr. Bilal Hussain','Neurologist',2,300000,'2013-01-10',NULL),
('Dr. Usman Ali','Pediatrician',3,200000,'2018-05-05',NULL),
('Dr. Imran Sheikh','Orthopedic Surgeon',4,350000,'2010-11-30',NULL),
('Dr. Kamran Butt','General Physician',5,150000,'2020-08-08',NULL);

INSERT INTO Doctors (FullName, Specialization, DepartmentID, Salary, HireDate, SupervisorID) VALUES
('Dr. Sara Malik','Cardiologist',1,250000,'2016-07-01',1),
('Dr. Ayesha Siddiqui','Neurologist',2,220000,'2019-09-20',2),
('Dr. Hina Raza','Pediatrician',3,180000,'2021-02-14',3),
('Dr. Zainab Farooq','Orthopedic Surgeon',4,260000,'2017-04-18',4),
('Dr. Nida Aslam','General Physician',5,140000,'2022-06-12',5);

INSERT INTO Patients (FullName, Gender, DOB, City, Phone)
SELECT 'Capstone Patient ' + RIGHT('00' + CONVERT(VARCHAR(2), n), 2),
       CASE WHEN n % 2 = 0 THEN 'F' ELSE 'M' END,
       DATEFROMPARTS(1970 + (n % 40), 1 + (n % 12), 1 + (n % 28)),
       CASE n % 5 WHEN 0 THEN 'Lahore' WHEN 1 THEN 'Karachi'
                  WHEN 2 THEN 'Bahawalpur' WHEN 3 THEN 'Multan' ELSE 'Islamabad' END,
       CASE WHEN n % 4 = 0 THEN NULL
            ELSE '0301-' + RIGHT('0000000' + CONVERT(VARCHAR(7), n), 7) END
FROM (VALUES
    (1),(2),(3),(4),(5),(6),(7),(8),(9),(10),(11),(12),(13),(14),(15),(16),(17),(18),
    (19),(20),(21),(22),(23),(24),(25),(26),(27),(28),(29),(30),(31),(32),(33),(34),(35)
) AS Numbers(n);

INSERT INTO Medicines (MedicineName, UnitPrice) VALUES
('Amoxicillin',90), ('Paracetamol',20), ('Omeprazole',35), ('Cetirizine',15);

INSERT INTO Rooms (RoomNo, Capacity) VALUES ('R101',2), ('R102',1), ('ICU1',1);
INSERT INTO Nurses (FullName, DepartmentID) VALUES ('Nurse Rabia',1), ('Nurse Sadia',3);

;WITH Numbers(n) AS
(
    SELECT 1
    UNION ALL SELECT n + 1 FROM Numbers WHERE n < 120
)
INSERT INTO Appointments (PatientID, DoctorID, AppointmentDate, Status, Fee)
SELECT 1 + ((n - 1) % 30),
       1 + ((n - 1) % 10),
       DATEADD(DAY, n % 180, '2026-01-01'),
       CASE WHEN n % 7 = 0 THEN 'Cancelled'
            WHEN n % 4 = 0 THEN 'Scheduled' ELSE 'Completed' END,
       1000 + (n % 3000)
FROM Numbers
OPTION (MAXRECURSION 0);

INSERT INTO Billing (AppointmentID, Amount, BillDate, IsPaid)
SELECT AppointmentID, Fee, AppointmentDate,
       CASE WHEN AppointmentID % 3 = 0 THEN 1 ELSE 0 END
FROM Appointments;

INSERT INTO Prescriptions (AppointmentID, MedicineID, Dosage, DurationDays)
SELECT AppointmentID, 1 + ((AppointmentID - 1) % 4),
       'Once daily', 5 + (AppointmentID % 10)
FROM Appointments
WHERE Status = 'Completed';

INSERT INTO Admissions (PatientID, RoomID, AdmitDate, DischargeDate) VALUES
(1,1,'2026-10-01','2026-10-04'),
(2,3,'2026-11-10',NULL),
(3,2,'2026-11-12','2026-11-15');

INSERT INTO AdmissionNurses (AdmissionID, NurseID) VALUES (1,1),(2,2),(3,2);
GO

-- Self-check expected counts: 6 departments, 10 doctors, 35 patients,
-- 4 medicines, 3 rooms, 2 nurses, 120 appointments, 120 bills,
-- 77 prescriptions, 3 admissions, and 3 admission-nurse links.
SELECT 'Departments' AS TableName, COUNT(*) AS RowCount FROM Departments
UNION ALL SELECT 'Doctors', COUNT(*) FROM Doctors
UNION ALL SELECT 'Patients', COUNT(*) FROM Patients
UNION ALL SELECT 'Medicines', COUNT(*) FROM Medicines
UNION ALL SELECT 'Rooms', COUNT(*) FROM Rooms
UNION ALL SELECT 'Nurses', COUNT(*) FROM Nurses
UNION ALL SELECT 'Appointments', COUNT(*) FROM Appointments
UNION ALL SELECT 'Billing', COUNT(*) FROM Billing
UNION ALL SELECT 'Prescriptions', COUNT(*) FROM Prescriptions
UNION ALL SELECT 'Admissions', COUNT(*) FROM Admissions
UNION ALL SELECT 'AdmissionNurses', COUNT(*) FROM AdmissionNurses;

SELECT COUNT(*) AS PatientsWithoutAppointments
FROM Patients p
WHERE NOT EXISTS (SELECT 1 FROM Appointments a WHERE a.PatientID = p.PatientID);

SELECT COUNT(*) AS OrphanAppointments
FROM Appointments a
LEFT JOIN Patients p ON p.PatientID = a.PatientID
LEFT JOIN Doctors d ON d.DoctorID = a.DoctorID
WHERE p.PatientID IS NULL OR d.DoctorID IS NULL;

SELECT COUNT(*) AS OrphanBills
FROM Billing b
LEFT JOIN Appointments a ON a.AppointmentID = b.AppointmentID
WHERE a.AppointmentID IS NULL;
