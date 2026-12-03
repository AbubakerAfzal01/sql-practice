# Day 14 - Multi-Table Joins and Set Operators

## What You Will Learn
- Joining four or more tables
- Stacking results with UNION and UNION ALL
- Comparing results with INTERSECT and EXCEPT
- Rules for set operators

## Key Definitions
- **Multi-table join:** A query joining three or more tables by chaining JOIN clauses.
- **UNION:** Combines the results of two queries and removes duplicates.
- **UNION ALL:** Combines the results of two queries and keeps duplicates; it avoids duplicate elimination, but actual performance depends on the query and data.
- **INTERSECT:** Returns only the rows that appear in both result sets.
- **EXCEPT:** Returns rows from the first result that do not appear in the second.
- **Set operator rule:** Both queries must return the same number of columns with compatible data types.

## Syntax / Commands Practiced

```sql
SELECT a FROM T1 UNION SELECT a FROM T2;
SELECT a FROM T1 UNION ALL SELECT a FROM T2;
SELECT a FROM T1 INTERSECT SELECT a FROM T2;
SELECT a FROM T1 EXCEPT SELECT a FROM T2;
```

## Practice Tasks
1. Medicines prescribed to each patient with the doctor's name.
2. Total billing amount per patient with patient name.
3. Completed appointments per department.
4. One list of all people (doctors and patients) with a Role column.
5. PatientIDs that have appointments but no bills.

Write your answers in `practice.sql`. Check them with `solutions.sql` only after you have tried.

## Files in This Folder
- `README.md` - summary and key definitions
- `multi-table-joins-and-set-operators.txt` - detailed notes with explanations and examples
- `practice.sql` - the tasks, ready for your answers
- `solutions.sql` - model answers

## Key Takeaway
Chain joins one at a time and verify each step; UNION, INTERSECT and EXCEPT work on whole result sets, not on matching columns.
