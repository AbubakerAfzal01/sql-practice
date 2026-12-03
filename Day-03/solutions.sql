-- Day 03 - ORDER BY and TOP - solutions (try first!)
USE HospitalDB;
GO

-- Task 1: Top 3 highest paid doctors.
SELECT TOP (3) FullName, Salary FROM Doctors ORDER BY Salary DESC;

-- Task 2: Patients sorted by date of birth, oldest first.
SELECT FullName, DOB FROM Patients ORDER BY DOB ASC;

-- Task 3: Top 5 most expensive appointments.
SELECT TOP (5) * FROM Appointments ORDER BY Fee DESC;

-- Task 4: Patients sorted by City A-Z, then by name Z-A.
SELECT FullName, City FROM Patients ORDER BY City ASC, FullName DESC;

-- Task 5: Top 2 doctors by salary including ties.
SELECT TOP (2) WITH TIES FullName, Salary FROM Doctors ORDER BY Salary DESC;
