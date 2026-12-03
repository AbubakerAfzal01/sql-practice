# Day 13 - SELF JOIN and CROSS JOIN

## What You Will Learn
- Joining a table to itself
- Hierarchy data such as doctor and supervisor
- The Cartesian product with CROSS JOIN
- Generating combinations with a VALUES list

## Key Definitions
- **SELF JOIN:** A join of a table with itself, using two different aliases.
- **Hierarchy:** Rows related to other rows of the same table, such as employee and manager.
- **CROSS JOIN:** Returns every combination of rows from two tables (Cartesian product): rows in A multiplied by rows in B.
- **Cartesian product:** The set of all possible pairs from two sets.
- **Table value constructor:** The (VALUES (...),(...)) AS t(col) syntax that creates a small temporary table inside a query.

## Syntax / Commands Practiced

```sql
SELECT e.Name, m.Name FROM Emp e LEFT JOIN Emp m ON e.ManagerID = m.EmpID;
SELECT * FROM A CROSS JOIN B;
CROSS JOIN (VALUES ('a'),('b')) AS t(col)
```

## Practice Tasks
1. Each doctor with their supervisor's name.
2. Pairs of doctors working in the same department (no duplicate pairs).
3. Department x Status grid using CROSS JOIN.
4. Doctors who are supervisors of at least one other doctor.
5. Count the rows in the Department x Status grid.

Write your answers in `practice.sql`. Check them with `solutions.sql` only after you have tried.

## Files in This Folder
- `README.md` - summary and key definitions
- `self-join-and-cross-join.txt` - detailed notes with explanations and examples
- `practice.sql` - the tasks, ready for your answers
- `solutions.sql` - model answers

## Key Takeaway
A self join needs two aliases of the same table; a CROSS JOIN creates every combination and should be used deliberately.
