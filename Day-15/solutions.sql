-- Day 15 - NULL Handling - solutions (try first!)
USE HospitalDB;
GO

-- Task 1: Patients with missing phone numbers.
SELECT FullName FROM Patients WHERE Phone IS NULL;

-- Task 2: Show phone or 'Not provided'.
SELECT FullName, ISNULL(Phone, 'Not provided') AS Phone FROM Patients;

-- Task 3: Count patients with and without phone numbers.
SELECT SUM(CASE WHEN Phone IS NULL THEN 1 ELSE 0 END) AS WithoutPhone, COUNT(Phone) AS WithPhone FROM Patients;

-- Task 4: Doctors with their supervisor name, showing 'No supervisor' if NULL.
SELECT d.FullName, ISNULL(s.FullName, 'No supervisor') AS Supervisor FROM Doctors d LEFT JOIN Doctors s ON d.SupervisorID = s.DoctorID;

-- Task 5: Safe division: average fee per appointment per doctor without a divide-by-zero risk.
SELECT DoctorID, SUM(Fee) / NULLIF(COUNT(*), 0) AS AvgFee FROM Appointments GROUP BY DoctorID;
