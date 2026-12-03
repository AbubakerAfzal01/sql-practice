# Day 18 - Data Types and Constraints

## What You Will Learn
- Choosing the right data type
- The six constraints: PRIMARY KEY, FOREIGN KEY, UNIQUE, NOT NULL, CHECK, DEFAULT
- IDENTITY columns
- Creating and altering tables (DDL)

## Key Definitions
- **Data type:** Defines what kind of value a column can hold and how much space it uses.
- **Constraint:** A rule on a column or table that the database enforces automatically to keep data valid.
- **NOT NULL:** The column must always have a value.
- **UNIQUE:** All values in the column must be different.
- **CHECK:** Only values that satisfy a condition are allowed, for example Salary > 0.
- **DEFAULT:** A value used automatically when none is supplied during INSERT.
- **IDENTITY:** A column whose value is generated automatically, e.g. IDENTITY(1,1) starts at 1 and increases by 1.
- **Primary key:** One per table, no NULLs; SQL Server creates a clustered index by default unless another clustered index or an explicit NONCLUSTERED choice changes that.
- **UNIQUE constraint:** Many per table; a nullable single-column unique key allows one NULL. SQL Server creates a nonclustered unique index by default unless configured otherwise.
- **DDL:** Data Definition Language: CREATE, ALTER, DROP, TRUNCATE.
- **Data integrity:** The accuracy and consistency of data. Constraints are the main tool to protect it.

## Syntax / Commands Practiced

```sql
CREATE TABLE t (id INT IDENTITY(1,1) PRIMARY KEY, name NVARCHAR(50) NOT NULL, ...);
ALTER TABLE t ADD col TYPE;
ALTER TABLE t ADD CONSTRAINT name CHECK (cond);
DROP TABLE IF EXISTS t;
```

## Practice Tasks
1. Create a Medicines table: MedicineID (identity PK), MedicineName (unique, required), UnitPrice (decimal, must be >= 0), InStock (bit, default 1).
2. Create a Rooms table with a unique room number and a capacity check.
3. Add a Floor column (nullable) to Rooms and then drop it.
4. In your notes explain why Phone is VARCHAR and not INT.
5. Add a nullable Manufacturer column to Medicines, then drop it.

Write your answers in `practice.sql`. Check them with `solutions.sql` only after you have tried.

## Files in This Folder
- `README.md` - summary and key definitions
- `data-types-and-constraints.txt` - detailed notes with explanations and examples
- `practice.sql` - the tasks, ready for your answers
- `solutions.sql` - model answers

## Key Takeaway
Constraints let the database protect itself: choose precise data types and add PK, FK, UNIQUE, NOT NULL, CHECK and DEFAULT rules.
