# Day 06 - GROUP BY

## What You Will Learn
- Grouping rows to calculate per-group results
- The rule: every non-aggregated column must be in GROUP BY
- Grouping by more than one column
- Sorting grouped results

## Key Definitions
- **GROUP BY:** Splits rows into groups that share the same value(s) and lets aggregate functions run on each group.
- **Group:** A set of rows that have the same value in the grouping column(s).
- **Grouping column:** The column(s) listed in GROUP BY.
- **Per-group aggregate:** An aggregate calculated separately for every group, for example the number of doctors in each department.

## Syntax / Commands Practiced

```sql
SELECT col, COUNT(*) FROM t GROUP BY col;
SELECT a, b, SUM(c) FROM t GROUP BY a, b;
... GROUP BY col ORDER BY COUNT(*) DESC;
```

## Practice Tasks
1. Number of doctors per department (by DepartmentID).
2. Total fee per appointment status.
3. Average doctor salary per specialization.
4. Number of patients per city and gender.
5. Appointments per doctor, highest first.

Write your answers in `practice.sql`. Check them with `solutions.sql` only after you have tried.

## Files in This Folder
- `README.md` - summary and key definitions
- `group-by.txt` - detailed notes with explanations and examples
- `practice.sql` - the tasks, ready for your answers
- `solutions.sql` - model answers

## Key Takeaway
GROUP BY answers 'for each X' questions; every selected column must be grouped or aggregated.
