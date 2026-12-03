-- Day 02 - WHERE Filtering - solutions (try first!)
USE HospitalDB;
GO

-- Task 1: Find all female patients.
SELECT * FROM Patients WHERE Gender = 'F';

-- Task 2: Doctors hired after 2018-01-01.
SELECT FullName, HireDate FROM Doctors WHERE HireDate > '2018-01-01';

-- Task 3: Patients from Lahore OR Karachi.
SELECT * FROM Patients WHERE City = 'Lahore' OR City = 'Karachi';

-- Task 4: Female patients from Lahore or Karachi (use brackets).
SELECT * FROM Patients WHERE (City = 'Lahore' OR City = 'Karachi') AND Gender = 'F';

-- Task 5: Completed appointments with a fee above 2500.
SELECT * FROM Appointments WHERE Status = 'Completed' AND Fee > 2500;
