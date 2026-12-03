-- Day 14 - Multi-Table Joins and Set Operators - solutions (try first!)
USE HospitalDB;
GO

-- Task 1: Medicines prescribed to each patient with the doctor's name.
SELECT p.FullName AS Patient, d.FullName AS Doctor, pr.MedicineName FROM Prescriptions pr JOIN Appointments a ON pr.AppointmentID = a.AppointmentID JOIN Patients p ON a.PatientID = p.PatientID JOIN Doctors d ON a.DoctorID = d.DoctorID;

-- Task 2: Total billing amount per patient with patient name.
SELECT p.FullName, SUM(b.Amount) AS TotalBilled FROM Billing b JOIN Patients p ON b.PatientID = p.PatientID GROUP BY p.PatientID, p.FullName;

-- Task 3: Completed appointments per department.
SELECT dep.DepartmentName, COUNT(*) AS Completed FROM Appointments a JOIN Doctors d ON a.DoctorID = d.DoctorID JOIN Departments dep ON d.DepartmentID = dep.DepartmentID WHERE a.Status = 'Completed' GROUP BY dep.DepartmentName;

-- Task 4: One list of all people (doctors and patients) with a Role column.
SELECT FullName, 'Doctor' AS Role FROM Doctors UNION ALL SELECT FullName, 'Patient' FROM Patients;

-- Task 5: PatientIDs that have appointments but no bills.
SELECT PatientID FROM Appointments EXCEPT SELECT PatientID FROM Billing;
