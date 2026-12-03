# Day 05 - Aggregate Functions

## What You Will Learn
- COUNT, SUM, AVG, MIN and MAX
- Difference between COUNT(*), COUNT(column) and COUNT(DISTINCT column)
- How aggregates treat NULL values
- Integer division trap in AVG

## Key Definitions
- **Aggregate function:** A function that takes many rows and returns one value.
- **COUNT:** Counts rows (COUNT(*)) or non-NULL values (COUNT(column)).
- **SUM:** Adds up numeric values.
- **AVG:** Returns the average of numeric values.
- **MIN / MAX:** Return the smallest and largest value.
- **Scalar result:** A single value, which is what an aggregate without GROUP BY returns.

## Syntax / Commands Practiced

```sql
SELECT COUNT(*) FROM t;
SELECT COUNT(col), COUNT(DISTINCT col) FROM t;
SELECT SUM(col), AVG(col), MIN(col), MAX(col) FROM t WHERE ...;
```

## Practice Tasks
1. Total number of appointments.
2. Total fee of Completed appointments.
3. Oldest and youngest patient date of birth.
4. How many patients have a phone and how many in total?
5. Average prescription duration in days (with decimals).

Write your answers in `practice.sql`. Check them with `solutions.sql` only after you have tried.

## Files in This Folder
- `README.md` - summary and key definitions
- `aggregate-functions.txt` - detailed notes with explanations and examples
- `practice.sql` - the tasks, ready for your answers
- `solutions.sql` - model answers

## Key Takeaway
Aggregates turn many rows into one value; remember that they ignore NULLs except COUNT(*).
