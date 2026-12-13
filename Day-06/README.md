# 📊 Day 06 — GROUP BY

<sub>PHASE 01 · SQL SERVER FOUNDATIONS · DAY 06 OF 34</sub>

## 🎯 What You Will Learn

- Grouping rows to calculate per-group results.
- The rule: every non-aggregated column must be in `GROUP BY`.
- Grouping by more than one column.
- Sorting grouped results.

## 📚 Key Definitions

| Term | Definition |
|---|---|
| **GROUP BY** | Splits rows into groups that share the same value(s) and lets aggregate functions run on each group. |
| **Group** | A set of rows that have the same value in the grouping column(s). |
| **Grouping Column** | The column(s) listed in `GROUP BY`. |
| **Per-group Aggregate** | An aggregate calculated separately for every group, for example the number of doctors in each department. |

## ⚙️ SQL Syntax and Commands

| Command | Purpose | Example |
|---|---|---|
| `GROUP BY` | Groups rows by a column. | `GROUP BY DepartmentID` |
| `COUNT(*)` | Counts rows in each group. | `COUNT(*)` |
| `SUM()` | Calculates the total for each group. | `SUM(Fee)` |
| `AVG()` | Calculates the average for each group. | `AVG(Salary)` |
| Multiple Columns | Groups rows using multiple columns. | `GROUP BY City, Gender` |
| `ORDER BY` | Sorts grouped results. | `ORDER BY COUNT(*) DESC` |

## 💻 Syntax / Commands Practiced

```sql
-- Group rows by one column
SELECT
    col,
    COUNT(*)
FROM table_name
GROUP BY col;

-- Group rows by multiple columns
SELECT
    a,
    b,
    SUM(c)
FROM table_name
GROUP BY a, b;

-- Group and sort results
SELECT
    col,
    COUNT(*) AS Total
FROM table_name
GROUP BY col
ORDER BY COUNT(*) DESC;
```

## 📝 Practice Tasks

Complete the following exercises in `practice.sql`.

| # | Task |
|:-:|---|
| 01 | Find the number of doctors per department (by DepartmentID). |
| 02 | Calculate the total fee per appointment status. |
| 03 | Find the average doctor salary per specialization. |
| 04 | Count the number of patients per city and gender. |
| 05 | Find the number of appointments per doctor, highest first. |

> **💡 Practice Rule:** Write your own answers first. Check them with `solutions.sql` only after you have tried.

## 📁 Files in This Folder

| File | Description |
|---|---|
| `README.md` | Summary and key definitions. |
| `group-by.txt` | Detailed notes with explanations and examples. |
| `practice.sql` | Practice tasks, ready for your answers. |
| `solutions.sql` | Model answers for checking your work. |

## 🔑 Key Takeaway

`GROUP BY` answers **"for each X"** questions by dividing rows into groups and calculating separate results for each group. Remember that every selected column must either be included in the `GROUP BY` clause or used inside an aggregate function.

---

**[📝 Practical Questions — DAY 06](https://github.com/AbubakerAfzal01/sql-practice/blob/main/Day-06/practice.sql)**　 **[💡 View Solutions — DAY 06](https://github.com/AbubakerAfzal01/sql-practice/blob/main/Day-06/solutions.sql)**

`◀` [Day 05](https://github.com/AbubakerAfzal01/sql-practice/tree/main/Day-05) ── **● Day 06** ── [Day 07](https://github.com/AbubakerAfzal01/sql-practice/tree/main/Day-07) `▶`

<p align="center">
  <a href="https://github.com/AbubakerAfzal01/sql-practice">🎓 Course Home</a>
</p>

<p align="center">
  <a href="https://github.com/AbubakerAfzal01/">🏠 GitHub Profile</a>
</p>
