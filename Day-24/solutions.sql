-- Day 24 - Subqueries - solutions (try first!)
USE HospitalDB;
GO

-- Task 1: Doctors earning above the overall average salary.
SELECT FullName, Salary FROM Doctors WHERE Salary > (SELECT AVG(Salary) FROM Doctors);

-- Task 2: Doctors earning above their own department's average (correlated).
SELECT d.FullName, d.Salary FROM Doctors d WHERE d.Salary > (SELECT AVG(d2.Salary) FROM Doctors d2 WHERE d2.DepartmentID = d.DepartmentID);

-- Task 3: Patients who never had an appointment using NOT EXISTS.
SELECT p.FullName FROM Patients p WHERE NOT EXISTS (SELECT 1 FROM Appointments a WHERE a.PatientID = p.PatientID);

-- Task 4: Appointments with a fee above the overall average fee.
SELECT * FROM Appointments WHERE Fee > (SELECT AVG(Fee) FROM Appointments);

-- Task 5: Doctors with more than 2 appointments using a derived table.
SELECT d.FullName, x.Cnt FROM (SELECT DoctorID, COUNT(*) AS Cnt FROM Appointments GROUP BY DoctorID) AS x JOIN Doctors d ON d.DoctorID = x.DoctorID WHERE x.Cnt > 2;
