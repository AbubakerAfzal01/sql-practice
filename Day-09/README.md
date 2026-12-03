# Day 09 - INNER JOIN

## What You Will Learn
- Why data is split across tables and how JOIN brings it back
- Writing an INNER JOIN with ON
- Using table aliases
- Joining three tables

## Key Definitions
- **JOIN:** Combines rows from two or more tables based on a related column.
- **INNER JOIN:** Returns only the rows that have a match in both tables.
- **ON clause:** The condition that defines how rows of the two tables match, usually PK = FK.
- **Table alias:** A short name given to a table in the query (d, p, a) to make it shorter and to avoid ambiguity.
- **Ambiguous column:** A column name that exists in more than one joined table; it must be prefixed with the table alias.
- **Normalization link:** Data is split into tables to avoid repetition, and joins are used to put it together again.

## Syntax / Commands Practiced

```sql
SELECT a.col, b.col FROM A a INNER JOIN B b ON a.key = b.key;
FROM A a JOIN B b ON ... JOIN C c ON ...   -- INNER is optional
```

## Practice Tasks
1. Doctor name with department name.
2. Appointment id, patient name, doctor name and date.
3. Completed appointments with the patient's city.
4. Appointments with fee above 2500 and the doctor's name.
5. Number of Completed appointments per department.

Write your answers in `practice.sql`. Check them with `solutions.sql` only after you have tried.

## Files in This Folder
- `README.md` - summary and key definitions
- `inner-join.txt` - detailed notes with explanations and examples
- `practice.sql` - the tasks, ready for your answers
- `solutions.sql` - model answers

## Key Takeaway
INNER JOIN returns only matching rows; always use aliases and a correct ON condition.
