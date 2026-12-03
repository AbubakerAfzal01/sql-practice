# Day 02 - WHERE Filtering

## What You Will Learn
- Filtering rows with WHERE
- Comparison operators: =, <>, >, <, >=, <=
- Logical operators: AND, OR, NOT
- How operator precedence works and why brackets matter
- Writing text and date values correctly

## Key Definitions
- **WHERE clause:** Filters rows. Only the rows for which the condition is true are returned.
- **Predicate:** A condition that evaluates to TRUE, FALSE or UNKNOWN, such as Salary > 200000.
- **Comparison operator:** Compares two values: =, <> (or !=), >, <, >=, <=.
- **Logical operator:** Combines conditions: AND (both true), OR (at least one true), NOT (reverses the result).
- **Operator precedence:** The order in which conditions are evaluated. NOT is first, then AND, then OR. Brackets override it.
- **Literal:** A fixed value written in the query, such as 'Lahore', 25000 or '2026-01-31'.

## Syntax / Commands Practiced

```sql
SELECT cols FROM t WHERE condition;
WHERE a = 1 AND b > 5
WHERE a = 1 OR b = 2
WHERE NOT a = 1
WHERE (a = 1 OR b = 2) AND c = 3
```

## Practice Tasks
1. Find all female patients.
2. Doctors hired after 2018-01-01.
3. Patients from Lahore OR Karachi.
4. Female patients from Lahore or Karachi (use brackets).
5. Completed appointments with a fee above 2500.

Write your answers in `practice.sql`. Check them with `solutions.sql` only after you have tried.

## Files in This Folder
- `README.md` - summary and key definitions
- `where-filtering.txt` - detailed notes with explanations and examples
- `practice.sql` - the tasks, ready for your answers
- `solutions.sql` - model answers

## Key Takeaway
WHERE filters rows before anything else, text and dates need single quotes, and brackets remove all doubt about AND/OR precedence.
