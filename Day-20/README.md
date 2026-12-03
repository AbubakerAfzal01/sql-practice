# Day 20 - Integrity Exercises

## What You Will Learn
- Breaking constraints on purpose and reading the errors
- Referential integrity and foreign key actions
- ON DELETE CASCADE, SET NULL and NO ACTION
- Adding and dropping constraints with ALTER TABLE

## Key Definitions
- **Referential integrity:** The rule that every foreign key value must match an existing primary key value in the parent table.
- **Parent table / Child table:** The parent holds the primary key (Patients); the child holds the foreign key (Appointments).
- **ON DELETE CASCADE:** When a parent row is deleted, its child rows are deleted automatically.
- **ON DELETE SET NULL:** When a parent row is deleted, the child's foreign key becomes NULL.
- **NO ACTION:** The default: deleting a parent that still has children is blocked with an error.
- **Orphan row:** A child row whose parent no longer exists; foreign keys prevent it.

## Syntax / Commands Practiced

```sql
ALTER TABLE t ADD CONSTRAINT CK_name CHECK (cond);
ALTER TABLE t DROP CONSTRAINT CK_name;
FOREIGN KEY (col) REFERENCES parent(col) ON DELETE CASCADE
```

## Practice Tasks
1. Add a CHECK so Fee must be >= 0 using ALTER TABLE.
2. Demonstrate ON DELETE CASCADE using Prescriptions (inside a transaction).
3. Try deleting a doctor that has appointments and explain the error.
4. Try to insert an invalid gender and an appointment for a missing patient; note the error numbers.
5. Attempt a negative appointment fee and observe the CHECK violation safely.

Write your answers in `practice.sql`. Check them with `solutions.sql` only after you have tried.

## Files in This Folder
- `README.md` - summary and key definitions
- `integrity-exercises.txt` - detailed notes with explanations and examples
- `practice.sql` - the tasks, ready for your answers
- `solutions.sql` - model answers

## Key Takeaway
Constraints are your safety net; practice triggering them so you understand every error message.
