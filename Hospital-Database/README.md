# Hospital Database

Run in SSMS, in this order:
1. `01_schema.sql` - creates HospitalDB and 6 tables
2. `02_sample_data.sql` - inserts sample rows

Tables: Departments, Doctors (SupervisorID = self reference), Patients, Appointments, Prescriptions, Billing.

Notes on the data:
- Radiology has no doctors (good for LEFT/RIGHT/FULL JOIN practice).
- Patients 17-20 have no appointments.
- Some patients have NULL Phone (NULL handling practice).
- You can re-run both scripts anytime to reset the data.
