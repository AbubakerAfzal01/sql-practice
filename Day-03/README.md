# Day 03 - ORDER BY and TOP

## What You Will Learn
- Sorting results with ORDER BY (ASC and DESC)
- Sorting by more than one column
- Limiting rows with TOP, TOP PERCENT and WITH TIES
- Why ORDER BY is needed together with TOP

## Key Definitions
- **ORDER BY:** Sorts the result set by one or more columns. It is the last clause that runs.
- **ASC / DESC:** Ascending (small to large, A to Z; the default) and descending order.
- **TOP (n):** SQL Server's way to return only the first n rows of a result.
- **TOP PERCENT:** Returns the first n percent of rows.
- **WITH TIES:** Used with TOP and ORDER BY. Also returns extra rows that tie with the last row.
- **Result set:** The rows and columns returned by a query.

## Syntax / Commands Practiced

```sql
SELECT cols FROM t ORDER BY col [ASC|DESC];
ORDER BY col1 ASC, col2 DESC
SELECT TOP (5) cols FROM t ORDER BY col DESC;
SELECT TOP (10) PERCENT ...
SELECT TOP (3) WITH TIES ... ORDER BY col;
```

## Practice Tasks
1. Top 3 highest paid doctors.
2. Patients sorted by date of birth, oldest first.
3. Top 5 most expensive appointments.
4. Patients sorted by City A-Z, then by name Z-A.
5. Top 2 doctors by salary including ties.

Write your answers in `practice.sql`. Check them with `solutions.sql` only after you have tried.

## Files in This Folder
- `README.md` - summary and key definitions
- `order-by-and-top.txt` - detailed notes with explanations and examples
- `practice.sql` - the tasks, ready for your answers
- `solutions.sql` - model answers

## Key Takeaway
ORDER BY controls the order, TOP controls how many rows, and TOP is only meaningful when paired with ORDER BY.
