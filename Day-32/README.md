# Day 32 - Capstone - Data Loading

## Goals
- Insert deterministic data: 35 patients, 10 doctors, 120 appointments, bills and prescriptions
- Check that there are no orphan rows
- Prepare data that exercises NULLs, ties, and empty groups

## Deliverables
- [x] `data.sql` runs after Day-31 `schema.sql`
- [x] `data.sql` ends with row-count and no-appointment checks

## Hints
- Generate many rows with INSERT ... SELECT and a numbers CTE.
- Dates cover several months so monthly reports are meaningful.
- Patients 31-35 and Radiology intentionally have no appointments/doctors.
- Re-run `schema.sql` before `data.sql` to reset; `data.sql` is not an append-safe script.

## Key Definitions
- **Capstone project:** A final project that combines everything learned in the course.
- **Schema script:** A .sql file that creates all tables and constraints from scratch.
- **Seed data:** Sample data inserted so that the database can be tested.
- **Business question:** A real-world question a query is written to answer, for example 'Which doctor earned the most this month?'

## Files in This Folder
- `README.md`
- `capstone-data-loading.txt` - working notes
- `data.sql` - complete deterministic seed data and built-in checks
- `work.sql` - your SQL for the day

## Key Takeaway
A project proves you can combine design, SQL, integrity and performance into one working system.

## Self-Check
- Expected base counts: 6 departments, 10 doctors, 35 patients, 4 medicines, 3 rooms, 2 nurses, 120 appointments, 120 bills, 77 prescriptions, 3 admissions, and 3 admission-nurse links.
- `PatientsWithoutAppointments` should return 5; `OrphanAppointments` and `OrphanBills` should each return 0.
