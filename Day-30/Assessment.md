# Day 30 - Final Assessment (use HospitalDB)

Time: 90 minutes. Allowed: Resources/SQL_Server_Cheatsheet.md only.

1. List patients older than 40, oldest first.
2. Number of appointments per doctor, only doctors with more than 3.
3. Doctors with their department names (include departments without doctors).
4. Patients who never had an appointment.
5. Total revenue (Fee) from Completed appointments per month.
6. Doctors earning more than the average of their own department.
7. Top 2 highest paid doctors in every department (window function).
8. Each doctor with the name of their supervisor.
9. Patients and their unpaid bill totals (only if the total is above 0).
10. Label each appointment fee as Low / Medium / High using CASE.
11. Most prescribed medicine(s) and how many times they were prescribed (include ties).
12. Create a view of completed appointments with patient and doctor names.
13. Write a stored procedure that takes a PatientID and returns their full appointment history.
14. Write a transaction that cancels an appointment and inserts a refund row (negative amount) into Billing; roll back on error.
15. Create an index that speeds up searching appointments by date and prove it with the execution plan (use BigAppointments from Day 29).

Scoring: 1 point each. 12+ = ready for the capstone.
