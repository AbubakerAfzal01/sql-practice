-- Day 12 - FULL OUTER JOIN - solutions (try first!)
USE HospitalDB;
GO

-- Task 1: Patients FULL JOIN Appointments - view the result.
SELECT p.FullName, a.AppointmentID FROM Patients p FULL OUTER JOIN Appointments a ON p.PatientID = a.PatientID;

-- Task 2: Departments FULL JOIN Doctors showing only unmatched rows.
SELECT dep.DepartmentName, d.FullName FROM Departments dep FULL OUTER JOIN Doctors d ON dep.DepartmentID = d.DepartmentID WHERE dep.DepartmentID IS NULL OR d.DoctorID IS NULL;

-- Task 3: Patients FULL JOIN Billing: who has no bills?
SELECT p.FullName, b.BillID FROM Patients p FULL OUTER JOIN Billing b ON p.PatientID = b.PatientID WHERE b.BillID IS NULL;

-- Task 4: In your notes explain when FULL JOIN differs from LEFT JOIN.
-- A FULL JOIN also keeps unmatched rows of the RIGHT table; a LEFT JOIN does not.

-- Task 5: List patients who have no billing row using FULL OUTER JOIN.
-- Expected: 10 rows (patients without any Billing row in the supplied sample).
SELECT p.PatientID, p.FullName
FROM Patients p
FULL OUTER JOIN Billing b ON b.PatientID = p.PatientID
WHERE b.BillID IS NULL
ORDER BY p.PatientID;
