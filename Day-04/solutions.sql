-- Day 04 - LIKE, IN, BETWEEN and Paging - solutions (try first!)
USE HospitalDB;
GO

-- Task 1: Patients whose name ends with 'a'.
SELECT * FROM Patients WHERE FullName LIKE '%a';

-- Task 2: Doctors in departments 1, 3 or 5 using IN.
SELECT FullName, DepartmentID FROM Doctors WHERE DepartmentID IN (1, 3, 5);

-- Task 3: Appointments in October 2026 using BETWEEN.
SELECT * FROM Appointments WHERE AppointmentDate BETWEEN '2026-10-01' AND '2026-10-31';

-- Task 4: Patients without a phone number.
SELECT FullName FROM Patients WHERE Phone IS NULL;

-- Task 5: Page 2 of the patients list with 5 rows per page.
SELECT PatientID, FullName FROM Patients ORDER BY PatientID OFFSET 5 ROWS FETCH NEXT 5 ROWS ONLY;
