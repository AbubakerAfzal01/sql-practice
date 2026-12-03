-- Day 05 - Aggregate Functions - solutions (try first!)
USE HospitalDB;
GO

-- Task 1: Total number of appointments.
SELECT COUNT(*) AS TotalAppointments FROM Appointments;

-- Task 2: Total fee of Completed appointments.
SELECT SUM(Fee) AS CompletedRevenue FROM Appointments WHERE Status = 'Completed';

-- Task 3: Oldest and youngest patient date of birth.
SELECT MIN(DOB) AS OldestDOB, MAX(DOB) AS YoungestDOB FROM Patients;

-- Task 4: How many patients have a phone and how many in total?
SELECT COUNT(Phone) AS WithPhone, COUNT(*) AS Total FROM Patients;

-- Task 5: Average prescription duration in days (with decimals).
SELECT AVG(CAST(DurationDays AS DECIMAL(10,2))) AS AvgDays FROM Prescriptions;
