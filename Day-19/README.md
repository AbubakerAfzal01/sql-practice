# Day 19 - INSERT, UPDATE and DELETE

## What You Will Learn
- Adding rows with INSERT
- Changing rows with UPDATE
- Removing rows with DELETE
- TRUNCATE vs DELETE vs DROP
- Copying data with INSERT ... SELECT and SELECT INTO
- Safe practice with transactions

## Key Definitions
- **DML:** Data Manipulation Language: INSERT, UPDATE, DELETE.
- **INSERT:** Adds new rows to a table.
- **UPDATE:** Changes values in existing rows.
- **DELETE:** Removes rows; can use WHERE and can be rolled back.
- **TRUNCATE TABLE:** Removes all rows quickly and resets identity; no WHERE; cannot be used on a table referenced by a foreign key.
- **DROP TABLE:** Removes the whole table (structure and data).
- **SELECT INTO:** Creates a new table from the result of a query.
- **Rows affected:** The number of rows changed, shown in the Messages tab of SSMS.

## Syntax / Commands Practiced

```sql
INSERT INTO t (c1, c2) VALUES (v1, v2), (v3, v4);
UPDATE t SET c1 = v WHERE cond;
DELETE FROM t WHERE cond;
INSERT INTO t2 (c1) SELECT c1 FROM t1;
SELECT * INTO t_copy FROM t;
```

## Practice Tasks
1. Add 2 new patients.
2. Give all Pediatrics doctors (DepartmentID 3) a 5% raise inside a transaction and check the result.
3. Delete cancelled appointments older than 2026-09-15 (check with SELECT first).
4. Create a backup copy of Doctors.
5. Compare the number of source and backup doctor rows.

Write your answers in `practice.sql`. Check them with `solutions.sql` only after you have tried.

## Files in This Folder
- `README.md` - summary and key definitions
- `insert-update-and-delete.txt` - detailed notes with explanations and examples
- `practice.sql` - the tasks, ready for your answers
- `solutions.sql` - model answers

## Key Takeaway
Always SELECT before you UPDATE or DELETE, and wrap changes in a transaction until you are sure.
