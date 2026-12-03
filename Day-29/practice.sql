-- Day 29 - Indexing and Execution Plans
USE HospitalDB;
GO

-- Task 1: Create the big table and compare logical reads before and after creating an index on AppointmentDate.



-- Task 2: Create a composite index on (PatientID, AppointmentDate).



-- Task 3: Rewrite YEAR(AppointmentDate) = 2026 as a sargable condition.



-- Task 4: List the indexes of the Appointments table and explain why indexing every column is a bad idea.

-- Task 5: Compare a date equality predicate with a YEAR(date) predicate in the actual execution plan.
