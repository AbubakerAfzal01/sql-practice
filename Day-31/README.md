# Day 31 - Capstone - Schema Design

## Goals
- Finalize the schema (8 or more tables) based on your Day 23 ERD
- Add every constraint: PK, FK, UNIQUE, CHECK, DEFAULT, NOT NULL
- Confirm the design is in 3NF

## Deliverables
- [ ] Final ERD image (erd-final.png)
- [x] `schema.sql` creates the full capstone schema (11 tables) from scratch in a disposable `HospitalDB`
- [ ] A short note on each normalization decision

## Hints
- Run `schema.sql`; it drops and recreates the course tables, so do not run it against data you need.
- The capstone uses a `Medicines` lookup table and `Prescriptions.MedicineID` FK.
- Re-run `schema.sql` to reset. Then confirm `sys.tables` contains 11 course tables.

## Key Definitions
- **Capstone project:** A final project that combines everything learned in the course.
- **Schema script:** A .sql file that creates all tables and constraints from scratch.
- **Seed data:** Sample data inserted so that the database can be tested.
- **Business question:** A real-world question a query is written to answer, for example 'Which doctor earned the most this month?'

## Files in This Folder
- `README.md`
- `capstone-schema-design.txt` - working notes
- `schema.sql` - complete runnable schema script
- `work.sql` - your SQL for the day

## Key Takeaway
A project proves you can combine design, SQL, integrity and performance into one working system.

## Self-Check
- `sys.tables` should report 11 user tables after running `schema.sql`.
- `sys.foreign_keys` should include the self-reference in Doctors, the medicine/prescription link, and the admission/nurse relationships.
- Run the script twice; the second run should succeed and leave the same schema.
