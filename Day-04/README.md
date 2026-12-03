# Day 04 - LIKE, IN, BETWEEN and Paging

## What You Will Learn
- Pattern searching with LIKE and wildcards
- Matching a list with IN
- Matching a range with BETWEEN
- Checking missing values with IS NULL
- Paging results with OFFSET ... FETCH

## Key Definitions
- **LIKE:** Compares text against a pattern.
- **Wildcard:** A special character in a LIKE pattern. % means any number of characters, _ means exactly one character, [abc] means one of the listed characters.
- **IN:** True if a value matches any value in a list.
- **BETWEEN:** True if a value lies between two values, both ends included.
- **IS NULL:** Tests for a missing (unknown) value.
- **Pagination:** Showing results page by page, for example 10 rows per page.
- **OFFSET ... FETCH:** Skips a number of rows and then returns the next number of rows. Requires ORDER BY.

## Syntax / Commands Practiced

```sql
WHERE col LIKE 'A%'
WHERE col IN ('a','b','c')
WHERE col BETWEEN 10 AND 20
WHERE col IS NULL / IS NOT NULL
ORDER BY col OFFSET 5 ROWS FETCH NEXT 5 ROWS ONLY;
```

## Practice Tasks
1. Patients whose name ends with 'a'.
2. Doctors in departments 1, 3 or 5 using IN.
3. Appointments in October 2026 using BETWEEN.
4. Patients without a phone number.
5. Page 2 of the patients list with 5 rows per page.

Write your answers in `practice.sql`. Check them with `solutions.sql` only after you have tried.

## Files in This Folder
- `README.md` - summary and key definitions
- `like-in-between-and-paging.txt` - detailed notes with explanations and examples
- `practice.sql` - the tasks, ready for your answers
- `solutions.sql` - model answers

## Key Takeaway
LIKE searches patterns, IN matches lists, BETWEEN matches ranges (inclusive), IS NULL finds missing data, and OFFSET/FETCH is SQL Server's paging tool.
