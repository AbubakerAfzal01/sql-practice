# 📊 Day 07 — HAVING and Order of Execution

<sub>PHASE 01 · SQL SERVER FOUNDATIONS · DAY 07 OF 34</sub>

## 🎯 What You Will Learn

- Filtering groups with `HAVING`.
- Difference between `WHERE` and `HAVING`.
- The logical order in which SQL Server processes a query.

## 📚 Key Definitions

| Term | Definition |
|---|---|
| **HAVING** | Filters groups after `GROUP BY`, usually using an aggregate function. |
| **WHERE vs HAVING** | `WHERE` filters individual rows before grouping; `HAVING` filters whole groups after grouping. |
| **Logical Query Processing** | The order in which SQL clauses are logically evaluated: `FROM`, `WHERE`, `GROUP BY`, `HAVING`, `SELECT`, `DISTINCT`, `ORDER BY`, `TOP`. |

## ⚙️ SQL Commands and Clauses

| Clause | Purpose | Example |
|---|---|---|
| `WHERE` | Filters individual rows before grouping. | `WHERE Status = 'COMPLETED'` |
| `GROUP BY` | Groups rows based on common values. | `GROUP BY DoctorID` |
| `HAVING` | Filters groups based on conditions. | `HAVING COUNT(*) > 3` |
| `ORDER BY` | Sorts the final grouped results. | `ORDER BY COUNT(*) DESC` |

## 💻 Syntax / Commands Practiced

```sql
-- Filter groups using COUNT
SELECT
    col,
    COUNT(*)
FROM table_name
GROUP BY col
HAVING COUNT(*) > 3;

-- Filter rows first, then filter groups
SELECT
    col,
    AVG(x)
FROM table_name
WHERE condition
GROUP BY col
HAVING AVG(x) > 100;
```

## 🔄 Logical Order of Query Execution

SQL Server logically processes query clauses in the following order:

| Step | Clause | Purpose |
|:-:|---|---|
| 01 | `FROM` | Identifies the source tables. |
| 02 | `WHERE` | Filters individual rows. |
| 03 | `GROUP BY` | Creates groups of rows. |
| 04 | `HAVING` | Filters the created groups. |
| 05 | `SELECT` | Selects the required columns and expressions. |
| 06 | `DISTINCT` | Removes duplicate results. |
| 07 | `ORDER BY` | Sorts the final results. |
| 08 | `TOP` | Limits the returned rows. |

## 📝 Practice Tasks

Complete the following exercises in `practice.sql`.

| # | Task |
|:-:|---|
| 01 | Find doctors with more than 3 appointments. |
| 02 | Find departments whose average salary is above 200000. |
| 03 | Find cities that have at least 3 patients. |
| 04 | Find doctors with at least 2 COMPLETED appointments. |
| 05 | Find appointment statuses with at least 5 appointments. |

> **💡 Practice Rule:** Write your own answers first. Check them with `solutions.sql` only after you have tried.

## 📁 Files in This Folder

| File | Description |
|---|---|
| `README.md` | Summary and key definitions. |
| `having-and-order-of-execution.txt` | Detailed notes with explanations and examples. |
| `practice.sql` | Practice tasks, ready for your answers. |
| `solutions.sql` | Model answers for checking your work. |

## 🔑 Key Takeaway

`WHERE` filters individual rows, while `HAVING` filters groups after aggregation. Understanding the logical order of SQL query processing helps explain why certain clauses work in specific positions and prevents common `GROUP BY` errors.

---

**[📝 Practical Questions — DAY 07](https://github.com/AbubakerAfzal01/sql-practice/blob/main/Day-07/practice.sql)**　 **[💡 View Solutions — DAY 07](https://github.com/AbubakerAfzal01/sql-practice/blob/main/Day-07/solutions.sql)**

`◀` [Day 06](https://github.com/AbubakerAfzal01/sql-practice/tree/main/Day-06) ── **● Day 07** ── [Day 08](https://github.com/AbubakerAfzal01/sql-practice/tree/main/Day-08) `▶`

<p align="center">
  <a href="https://github.com/AbubakerAfzal01/sql-practice">🎓 Course Home</a>
</p>

<p align="center">
  <a href="https://github.com/AbubakerAfzal01/">🏠 GitHub Profile</a>
</p>
