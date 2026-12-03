# Day 33 - Capstone - Queries, Views, Procedures and Indexes

## Goals
- Write 15-20 queries across joins, GROUP BY/HAVING, subqueries, CTEs, window functions and CASE
- Create at least 2 views and 2 stored procedures
- Create at least 2 indexes and show before/after execution plans

## Deliverables
- [x] `queries.sql` with 16 business questions, two views, two stored procedures, and two indexes
- [ ] Screenshots/evidence of actual before/after execution plans and logical reads (capture on your SQL Server; optimizer choice varies)

## Hints
- Revenue per month and per department.
- Top 3 busiest doctors per department.
- Patients with unpaid bills above a limit.
- Average days between visits per patient (LAG).
- Most prescribed medicines per specialization.
- Occupancy of rooms (Admissions).

## Key Definitions
- **Capstone project:** A final project that combines everything learned in the course.
- **Schema script:** A .sql file that creates all tables and constraints from scratch.
- **Seed data:** Sample data inserted so that the database can be tested.
- **Business question:** A real-world question a query is written to answer, for example 'Which doctor earned the most this month?'

## Files in This Folder
- `README.md`
- `capstone-queries-views-procedures-and-indexes.txt` - working notes
- `queries.sql` - runnable query set and reusable objects
- `work.sql` - your SQL for the day

## Key Takeaway
A project proves you can combine design, SQL, integrity and performance into one working system.

## Self-Check
- The query set contains 16 numbered SELECT exercises.
- `vw_CompletedAppointments`, `vw_UnpaidPatientBalances`, `usp_PatientHistory`, and `usp_RevenueBetween` should appear in the database after the script runs.
- The index experiment should be measured in SSMS. Do not assume the post-index plan must use a seek; record the actual plan and logical reads.
