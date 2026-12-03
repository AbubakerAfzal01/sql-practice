# Day 12 - FULL OUTER JOIN

## What You Will Learn
- Keeping unmatched rows from both tables
- Finding mismatches in either direction
- When FULL JOIN is useful in real work

## Key Definitions
- **FULL OUTER JOIN:** Returns all rows from both tables. Matching rows are combined; unmatched rows get NULLs for the other side.
- **Data reconciliation:** Comparing two data sets to find records that exist in one but not in the other.
- **Mismatch:** A row that exists in only one of the two tables.

## Syntax / Commands Practiced

```sql
SELECT ... FROM A FULL OUTER JOIN B ON A.k = B.k;
... WHERE A.k IS NULL OR B.k IS NULL   -- only the mismatches
```

## Practice Tasks
1. Patients FULL JOIN Appointments - view the result.
2. Departments FULL JOIN Doctors showing only unmatched rows.
3. Patients FULL JOIN Billing: who has no bills?
4. In your notes explain when FULL JOIN differs from LEFT JOIN.
5. List patients who have no billing row using FULL OUTER JOIN.

Write your answers in `practice.sql`. Check them with `solutions.sql` only after you have tried.

## Files in This Folder
- `README.md` - summary and key definitions
- `full-outer-join.txt` - detailed notes with explanations and examples
- `practice.sql` - the tasks, ready for your answers
- `solutions.sql` - model answers

## Key Takeaway
FULL OUTER JOIN keeps everything from both sides and is the tool for finding mismatches between two tables.
