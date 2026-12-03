# Day 10 - LEFT JOIN

## What You Will Learn
- Keeping all rows of the left table
- Finding rows that have no match
- Counting with LEFT JOIN (COUNT(column) vs COUNT(*))

## Key Definitions
- **LEFT JOIN (LEFT OUTER JOIN):** Returns all rows from the left table and the matching rows from the right table. Where there is no match, the right-side columns are NULL.
- **Left table:** The table written before the JOIN keyword.
- **Anti-join pattern:** LEFT JOIN plus WHERE right.key IS NULL to find rows with no match.
- **Outer join:** A join that can keep unmatched rows (LEFT, RIGHT and FULL).

## Syntax / Commands Practiced

```sql
SELECT ... FROM A LEFT JOIN B ON A.k = B.k;
... WHERE B.k IS NULL   -- rows of A with no match in B
```

## Practice Tasks
1. Patients who never booked an appointment.
2. All departments with their doctors (include empty departments).
3. Doctors with no Scheduled appointments (keep the status predicate in the JOIN).
4. Number of appointments per patient, including patients with 0.
5. Patients with no Completed appointments.
6. Challenge: rewrite Task 1 with NOT EXISTS and compare the results.

Write your answers in `practice.sql`. Check them with `solutions.sql` only after you have tried.

## Files in This Folder
- `README.md` - summary and key definitions
- `left-join.txt` - detailed notes with explanations and examples
- `practice.sql` - the tasks, ready for your answers
- `solutions.sql` - model answers

## Key Takeaway
LEFT JOIN keeps every left row; add WHERE right.key IS NULL to find missing matches.

## Self-Check
- Task 3 must return at least one doctor with the supplied sample data; check `solutions.sql` for the expected doctor and why the filter belongs in `ON`.
- Task 4 must include patients with zero appointments and show a count of 0, not 1.
- For every task, compare both the output columns and row count with the labeled expected-result comments in `solutions.sql`.
