# Day 24 - Subqueries

## What You Will Learn
- Subqueries in WHERE, FROM and SELECT
- IN, EXISTS, ANY and ALL
- Correlated subqueries
- When to use a subquery and when to use a JOIN

## Key Definitions
- **Subquery (inner query):** A query nested inside another query, written in brackets.
- **Outer query:** The main query that uses the result of the subquery.
- **Scalar subquery:** A subquery that returns exactly one value.
- **Multi-row subquery:** A subquery that returns a list of values; used with IN, ANY, ALL.
- **Correlated subquery:** A subquery that refers to a column of the outer query, so it is evaluated once per outer row.
- **Derived table:** A subquery in the FROM clause that acts like a temporary table and needs an alias.
- **EXISTS:** True if the subquery returns at least one row.

## Syntax / Commands Practiced

```sql
WHERE col > (SELECT AVG(col) FROM t)
WHERE col IN (SELECT col FROM t2)
WHERE EXISTS (SELECT 1 FROM t2 WHERE t2.k = t1.k)
FROM (SELECT ...) AS x
```

## Practice Tasks
1. Doctors earning above the overall average salary.
2. Doctors earning above their own department's average (correlated).
3. Patients who never had an appointment using NOT EXISTS.
4. Appointments with a fee above the overall average fee.
5. Doctors with more than 2 appointments using a derived table.

Write your answers in `practice.sql`. Check them with `solutions.sql` only after you have tried.

## Files in This Folder
- `README.md` - summary and key definitions
- `subqueries.txt` - detailed notes with explanations and examples
- `practice.sql` - the tasks, ready for your answers
- `solutions.sql` - model answers

## Key Takeaway
A subquery is a query inside a query; correlated subqueries run per outer row and EXISTS is the safest way to test for presence.
