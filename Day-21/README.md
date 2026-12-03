# Day 21 - ER Diagrams and First Normal Form

## What You Will Learn
- Entities, attributes and relationships
- Cardinality: one-to-one, one-to-many, many-to-many
- Junction tables for many-to-many relationships
- Problems of badly designed tables and First Normal Form

## Key Definitions
- **Entity:** A real-world thing about which data is stored; it becomes a table (Patient, Doctor).
- **Attribute:** A property of an entity; it becomes a column.
- **Relationship:** An association between entities, for example a Doctor treats a Patient.
- **Cardinality:** How many instances of one entity relate to another: 1:1, 1:N, M:N.
- **ER Diagram (ERD):** A diagram showing entities, their attributes and their relationships.
- **Junction (bridge) table:** A table with two foreign keys that implements a many-to-many relationship.
- **Normalization:** Organizing tables to reduce redundancy and avoid update, insert and delete anomalies.
- **1NF (First Normal Form):** Each row-column intersection holds one value from the column's domain; do not store repeating groups. Use a key to identify rows.
- **Anomaly:** A problem caused by redundancy: changing data in one place but not in another.

## Syntax / Commands Practiced

```sql
1:N  ->  put the FK on the 'many' side
M:N  ->  create a junction table with two FKs
1NF  ->  one value per cell
```

## Practice Tasks
1. Draw an ER diagram for Patients, Doctors, Departments and Appointments (on paper or draw.io).
2. Convert a table with comma-separated phone numbers into 1NF (write the CREATE TABLE statements).
3. Identify the many-to-many relationships in the hospital domain.
4. Write the relationship (1:1, 1:N, M:N) for: Department-Doctor, Patient-Bill, Appointment-Prescription.
5. Identify the primary key and foreign key in Appointments and explain which side holds the foreign keys in a 1:N relationship.

Write your answers in `practice.sql`. Check them with `solutions.sql` only after you have tried.

## Files in This Folder
- `README.md` - summary and key definitions
- `er-diagrams-and-first-normal-form.txt` - detailed notes with explanations and examples
- `practice.sql` - the tasks, ready for your answers
- `solutions.sql` - model answers

## Key Takeaway
Good design starts with entities and relationships; 1NF means one value per cell and no repeating groups.
