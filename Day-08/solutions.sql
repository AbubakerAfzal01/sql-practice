-- Day 08 - DISTINCT and Mixed Practice - solutions (try first!)
USE HospitalDB;
GO

-- Task 1: List unique doctor specializations.
SELECT DISTINCT Specialization FROM Doctors;

-- Task 2: How many different patients visited each doctor?
SELECT DoctorID, COUNT(DISTINCT PatientID) AS UniquePatients FROM Appointments GROUP BY DoctorID;

-- Task 3: Top 3 cities by patient count, only cities with at least 2 patients.
SELECT TOP (3) City, COUNT(*) AS Cnt FROM Patients GROUP BY City HAVING COUNT(*) >= 2 ORDER BY Cnt DESC;

-- Task 4: Unique City + Gender combinations.
SELECT DISTINCT City, Gender FROM Patients ORDER BY City;

-- Task 5: Count the number of distinct patient cities.
-- Expected: one row with CityCount = 5.
SELECT COUNT(DISTINCT City) AS CityCount FROM Patients;
