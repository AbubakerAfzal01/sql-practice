# Day 11 - RIGHT JOIN

## What You Will Learn
- Keeping all rows of the right table
- Why RIGHT JOIN is rarely used
- Rewriting a RIGHT JOIN as a LEFT JOIN

## Key Definitions
- **RIGHT JOIN (RIGHT OUTER JOIN):** Returns all rows from the right table and the matching rows from the left table; unmatched left columns are NULL.
- **Right table:** The table written after the JOIN keyword.
- **Equivalent rewrite:** A RIGHT JOIN B is the same as B LEFT JOIN A.

## Syntax / Commands Practiced

```sql
SELECT ... FROM A RIGHT JOIN B ON A.k = B.k;
```

## Practice Tasks
1. Show every department even if it has no doctor.
2. Rewrite the previous query as a LEFT JOIN.
3. Count doctors per department including zero counts.
4. Which departments have no doctor?
5. Rewrite Task 4 with NOT EXISTS instead of an outer join.

Write your answers in `practice.sql`. Check them with `solutions.sql` only after you have tried.

## Files in This Folder
- `README.md` - summary and key definitions
- `right-join.txt` - detailed notes with explanations and examples
- `practice.sql` - the tasks, ready for your answers
- `solutions.sql` - model answers

## Key Takeaway
RIGHT JOIN is LEFT JOIN with the tables swapped; learn to read it, but prefer writing LEFT JOIN.
