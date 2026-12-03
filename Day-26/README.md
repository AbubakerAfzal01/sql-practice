# Day 26 - Window Functions

## What You Will Learn
- The OVER clause with PARTITION BY and ORDER BY
- Ranking: ROW_NUMBER, RANK, DENSE_RANK, NTILE
- LAG and LEAD
- Running totals and moving calculations

## Key Definitions
- **Window function:** A function that performs a calculation across a set of rows related to the current row without collapsing them into one row.
- **OVER clause:** Defines the window (set of rows) for a window function.
- **PARTITION BY:** Splits the rows into independent groups for the window; like GROUP BY but without removing rows.
- **ROW_NUMBER:** Gives each row a unique number inside its partition.
- **RANK / DENSE_RANK:** Rank with ties. RANK leaves gaps after ties (1,1,3); DENSE_RANK does not (1,1,2).
- **LAG / LEAD:** Access the value of the previous / next row.
- **Running total:** A cumulative sum calculated row by row.

## Syntax / Commands Practiced

```sql
ROW_NUMBER() OVER (PARTITION BY a ORDER BY b)
RANK() OVER (ORDER BY b DESC)
SUM(x) OVER (ORDER BY d ROWS UNBOUNDED PRECEDING)
LAG(col, 1) OVER (PARTITION BY k ORDER BY d)
```

## Practice Tasks
1. Top-paid doctor in each department.
2. Running total of fees by date.
3. Previous visit date for each patient using LAG.
4. Each doctor's salary next to their department average.
5. Second highest salary overall.

Write your answers in `practice.sql`. Check them with `solutions.sql` only after you have tried.

## Files in This Folder
- `README.md` - summary and key definitions
- `window-functions.txt` - detailed notes with explanations and examples
- `practice.sql` - the tasks, ready for your answers
- `solutions.sql` - model answers

## Key Takeaway
Window functions add per-row analytics without collapsing rows; remember PARTITION BY = groups and wrap them in a CTE to filter on them.
