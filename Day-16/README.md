# Day 16 - CASE Expressions

## What You Will Learn
- Adding IF/ELSE logic inside a query
- Simple CASE and searched CASE
- Using CASE with GROUP BY and aggregates
- Pivot-style counting with SUM(CASE ...)

## Key Definitions
- **CASE expression:** Returns a value based on conditions, like if/else.
- **Searched CASE:** CASE WHEN condition THEN value ... ELSE value END. Each WHEN has its own condition.
- **Simple CASE:** CASE column WHEN value THEN result ... END. Compares one column with fixed values.
- **Conditional aggregation:** Using CASE inside SUM or COUNT to count or add only rows that meet a condition.
- **Derived column:** A new column calculated in the query that is not stored in the table.

## Syntax / Commands Practiced

```sql
CASE WHEN cond1 THEN v1 WHEN cond2 THEN v2 ELSE v3 END
CASE col WHEN 'A' THEN 1 WHEN 'B' THEN 2 END
SUM(CASE WHEN cond THEN 1 ELSE 0 END)
```

## Practice Tasks
1. Label doctors 'Senior' (hired before 2015-01-01) or 'Junior'.
2. Show gender as Male/Female text.
3. Count patients per age group (Child under 18, Adult).
4. Completed vs Cancelled appointments per doctor in one row.
5. Count appointments in Low (<2000), Medium (2000-2999), and High (>=3000) fee bands.

Write your answers in `practice.sql`. Check them with `solutions.sql` only after you have tried.

## Files in This Folder
- `README.md` - summary and key definitions
- `case-expressions.txt` - detailed notes with explanations and examples
- `practice.sql` - the tasks, ready for your answers
- `solutions.sql` - model answers

## Key Takeaway
CASE brings if/else logic into SQL; combine it with SUM or COUNT for compact summary reports.
