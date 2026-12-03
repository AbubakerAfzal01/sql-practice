# Day 07 - HAVING and Order of Execution

## What You Will Learn
- Filtering groups with HAVING
- Difference between WHERE and HAVING
- The logical order in which SQL Server runs a query

## Key Definitions
- **HAVING:** Filters groups after GROUP BY, usually using an aggregate function.
- **WHERE vs HAVING:** WHERE filters individual rows before grouping; HAVING filters whole groups after grouping.
- **Logical query processing:** The order in which clauses are evaluated: FROM, WHERE, GROUP BY, HAVING, SELECT, DISTINCT, ORDER BY, TOP.

## Syntax / Commands Practiced

```sql
SELECT col, COUNT(*) FROM t GROUP BY col HAVING COUNT(*) > 3;
SELECT col, AVG(x) FROM t WHERE cond GROUP BY col HAVING AVG(x) > 100;
```

## Practice Tasks
1. Doctors with more than 3 appointments.
2. Departments whose average salary is above 200000.
3. Cities that have at least 3 patients.
4. Doctors with at least 2 COMPLETED appointments.
5. Appointment statuses with at least 5 appointments.

Write your answers in `practice.sql`. Check them with `solutions.sql` only after you have tried.

## Files in This Folder
- `README.md` - summary and key definitions
- `having-and-order-of-execution.txt` - detailed notes with explanations and examples
- `practice.sql` - the tasks, ready for your answers
- `solutions.sql` - model answers

## Key Takeaway
WHERE filters rows, HAVING filters groups; knowing the execution order explains most GROUP BY errors.
