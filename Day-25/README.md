# Day 25 - Common Table Expressions (CTEs)

## What You Will Learn
- Writing a CTE with WITH
- Chaining multiple CTEs
- Using a CTE to simplify a subquery
- Recursive CTEs for hierarchies

## Key Definitions
- **CTE (Common Table Expression):** A named temporary result set defined with WITH that exists only for the next statement.
- **Anchor member:** The starting query of a recursive CTE.
- **Recursive member:** The part of a recursive CTE that refers to the CTE itself to get the next level.
- **Hierarchy:** Rows arranged in levels, such as a supervisor chain.
- **MAXRECURSION:** A query hint that limits how many times a recursive CTE can repeat (default 100).

## Syntax / Commands Practiced

```sql
WITH name AS (SELECT ...) SELECT ... FROM name;
WITH a AS (...), b AS (... FROM a ...) SELECT ...
WITH r AS (anchor UNION ALL recursive-member) SELECT * FROM r;
```

## Practice Tasks
1. Rewrite the Day 24 'derived table' query as a CTE.
2. Two chained CTEs: monthly completed revenue, then only months above the average.
3. Print the supervisor hierarchy with levels.
4. Generate numbers 1 to 10 with a recursive CTE.
5. Use a non-recursive CTE to list Scheduled appointments with patient names.

Write your answers in `practice.sql`. Check them with `solutions.sql` only after you have tried.

## Files in This Folder
- `README.md` - summary and key definitions
- `common-table-expressions-ctes.txt` - detailed notes with explanations and examples
- `practice.sql` - the tasks, ready for your answers
- `solutions.sql` - model answers

## Key Takeaway
A CTE names a step of your query so complex logic reads top to bottom; recursive CTEs walk hierarchies.
