# Day 15 - NULL Handling

## What You Will Learn
- What NULL really means
- Three-valued logic
- IS NULL, ISNULL, COALESCE and NULLIF
- How NULL behaves in aggregates, joins and sorting

## Key Definitions
- **NULL:** A marker for missing or unknown data. It is not zero and not an empty string.
- **Three-valued logic:** SQL conditions can be TRUE, FALSE or UNKNOWN. Any comparison with NULL gives UNKNOWN.
- **IS NULL / IS NOT NULL:** The only correct way to test for NULL.
- **ISNULL(a, b):** SQL Server function that returns b when a is NULL.
- **COALESCE(a, b, c, ...):** ANSI standard function that returns the first non-NULL value in the list.
- **NULLIF(a, b):** Returns NULL if a equals b, otherwise returns a. Often used to avoid division by zero.

## Syntax / Commands Practiced

```sql
WHERE col IS NULL
SELECT ISNULL(col, 'default')
SELECT COALESCE(a, b, 'default')
SELECT x / NULLIF(y, 0)
```

## Practice Tasks
1. Patients with missing phone numbers.
2. Show phone or 'Not provided'.
3. Count patients with and without phone numbers.
4. Doctors with their supervisor name, showing 'No supervisor' if NULL.
5. Safe division: average fee per appointment per doctor without a divide-by-zero risk.

Write your answers in `practice.sql`. Check them with `solutions.sql` only after you have tried.

## Files in This Folder
- `README.md` - summary and key definitions
- `null-handling.txt` - detailed notes with explanations and examples
- `practice.sql` - the tasks, ready for your answers
- `solutions.sql` - model answers

## Key Takeaway
NULL means unknown: test it with IS NULL, replace it with ISNULL or COALESCE, and remember it never equals anything.
