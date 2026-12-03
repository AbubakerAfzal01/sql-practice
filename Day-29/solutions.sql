-- Day 29 - Indexing and Execution Plans - solutions (try first!)
USE HospitalDB;
GO

-- Run this first (creates a 100,000-row test table)
DROP TABLE IF EXISTS BigAppointments;
CREATE TABLE BigAppointments (ID INT IDENTITY PRIMARY KEY, PatientID INT, DoctorID INT, AppointmentDate DATE, Fee DECIMAL(8,2));
;WITH Numbers(n) AS
(
    SELECT 1
    UNION ALL
    SELECT n + 1 FROM Numbers WHERE n < 100000
)
INSERT INTO BigAppointments (PatientID, DoctorID, AppointmentDate, Fee)
SELECT (n % 20) + 1,
       (n % 10) + 1,
       DATEADD(DAY, n % 365, '2026-01-01'),
       1000 + (n % 3001)
FROM Numbers
OPTION (MAXRECURSION 0);
GO

-- Task 1: Create the big table and compare logical reads before and after creating an index on AppointmentDate.
-- Use the scripts in the notes. Record the logical reads from the Messages tab before and after.
DROP INDEX IF EXISTS IX_Big_Date ON BigAppointments;
SET STATISTICS IO ON;
SELECT AppointmentDate, Fee FROM BigAppointments WHERE AppointmentDate = '2026-06-15';
CREATE NONCLUSTERED INDEX IX_Big_Date ON BigAppointments(AppointmentDate) INCLUDE (Fee);
SELECT AppointmentDate, Fee FROM BigAppointments WHERE AppointmentDate = '2026-06-15';

-- Task 2: Create a composite index on (PatientID, AppointmentDate).
CREATE NONCLUSTERED INDEX IX_Big_Patient_Date ON BigAppointments(PatientID, AppointmentDate);

-- Task 3: Rewrite YEAR(AppointmentDate) = 2026 as a sargable condition.
SELECT COUNT(*) FROM BigAppointments WHERE AppointmentDate >= '2026-01-01' AND AppointmentDate < '2027-01-01';

-- Task 4: List the indexes of the Appointments table and explain why indexing every column is a bad idea.
EXEC sp_helpindex 'Appointments';
-- Every index must be updated on each INSERT/UPDATE/DELETE, and it takes storage.

-- Task 5: Compare predicate forms; record what your actual plan does.
-- Expected: both return the same appointment rows; use the actual plan/IO
-- instead of assuming a seek must be selected for this small teaching table.
SELECT AppointmentID, AppointmentDate, Fee
FROM Appointments
WHERE AppointmentDate >= '2026-10-01' AND AppointmentDate < '2026-11-01';

SELECT AppointmentID, AppointmentDate, Fee
FROM Appointments
WHERE YEAR(AppointmentDate) = 2026
  AND MONTH(AppointmentDate) = 10;
