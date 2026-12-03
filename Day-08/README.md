# Day 08 - DISTINCT and Mixed Practice

## What You Will Learn
- Removing duplicates with DISTINCT
- COUNT(DISTINCT column)
- Combining WHERE, GROUP BY, HAVING, ORDER BY and TOP in one query
- Revision of Days 1-7

## Key Definitions
- **DISTINCT:** Removes duplicate rows from the result.
- **Duplicate row:** A row whose selected column values are identical to another row in the result.
- **Unique count:** The number of different values in a column, obtained with COUNT(DISTINCT column).

## Syntax / Commands Practiced

```sql
SELECT DISTINCT col FROM t;
SELECT DISTINCT a, b FROM t;
SELECT COUNT(DISTINCT col) FROM t;
```

## Practice Tasks
1. List unique doctor specializations.
2. How many different patients visited each doctor?
3. Top 3 cities by patient count, only cities with at least 2 patients.
4. Unique City + Gender combinations.
5. Count the number of distinct patient cities.

Write your answers in `practice.sql`. Check them with `solutions.sql` only after you have tried.

## Files in This Folder
- `README.md` - summary and key definitions
- `distinct-and-mixed-practice.txt` - detailed notes with explanations and examples
- `practice.sql` - the tasks, ready for your answers
- `solutions.sql` - model answers

## Key Takeaway
DISTINCT removes duplicates and COUNT(DISTINCT) counts unique values; Day 8 is the checkpoint before the joins block.
