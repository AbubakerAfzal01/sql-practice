# 📊 Day 08 — DISTINCT and Mixed Practice

<sub>PHASE 01 · SQL SERVER FOUNDATIONS · DAY 08 OF 34</sub>

## 🎯 What You Will Learn

- Removing duplicate rows with `DISTINCT`.
- Understanding `COUNT(DISTINCT column)`.
- Combining `WHERE`, `GROUP BY`, `HAVING`, `ORDER BY` and `TOP` in a single query.
- Revising the concepts covered in Days 01–07.

## 📚 Key Definitions

| Term | Definition |
|---|---|
| **DISTINCT** | Removes duplicate rows from the query result based on the selected columns. |
| **Duplicate Row** | A row whose selected column values are identical to another row in the result. |
| **Unique Count** | The number of different non-`NULL` values in a column, obtained using `COUNT(DISTINCT column)`. |

## ⚙️ SQL Commands and Functions

| Command | Purpose | Example |
|---|---|---|
| `DISTINCT` | Returns unique values from a column. | `SELECT DISTINCT Specialization FROM Doctors;` |
| Multiple Columns | Returns unique combinations of selected columns. | `SELECT DISTINCT City, Gender FROM Patients;` |
| `COUNT(DISTINCT)` | Counts unique, non-`NULL` values. | `SELECT COUNT(DISTINCT City) FROM Patients;` |
| `TOP` | Limits the number of rows returned. | `SELECT TOP 3 * FROM Patients;` |

## 💻 Syntax / Commands Practiced

```sql
-- Retrieve unique values
SELECT DISTINCT column_name
FROM table_name;

-- Retrieve unique combinations of multiple columns
SELECT DISTINCT
    column1,
    column2
FROM table_name;

-- Count unique non-NULL values
SELECT COUNT(DISTINCT column_name)
FROM table_name;

-- Combine filtering, grouping, sorting and TOP
SELECT TOP 3
    column_name,
    COUNT(*) AS Total
FROM table_name
WHERE condition
GROUP BY column_name
HAVING COUNT(*) >= 2
ORDER BY COUNT(*) DESC;
```

## 📝 Practice Tasks

Complete the following exercises in `practice.sql`.

| # | Task |
|:-:|---|
| 01 | List unique doctor specializations. |
| 02 | Find how many different patients visited each doctor. |
| 03 | Find the top 3 cities by patient count, including only cities with at least 2 patients. |
| 04 | Find unique City and Gender combinations. |
| 05 | Count the number of distinct patient cities. |

> **💡 Practice Rule:** Write your own answers first. Check them with `solutions.sql` only after you have tried.

## 📁 Files in This Folder

| File | Description |
|---|---|
| `README.md` | Summary and key definitions. |
| `distinct-and-mixed-practice.txt` | Detailed notes with explanations and examples. |
| `practice.sql` | Practice tasks, ready for your answers. |
| `solutions.sql` | Model answers for checking your work. |

## 🔑 Key Takeaway

`DISTINCT` removes duplicate rows based on the selected columns, while `COUNT(DISTINCT column)` counts unique, non-`NULL` values. Day 08 combines the concepts covered in Days 01–07 and serves as the checkpoint before moving into the SQL Joins block.

---

[**📝 Practical Questions — DAY 08**](https://github.com/AbubakerAfzal01/sql-practice/blob/main/Day-08/practice.sql)　 [**💡 View Solutions — DAY 08**](https://github.com/AbubakerAfzal01/sql-practice/blob/main/Day-08/solutions.sql)

`◀` [Day 07](https://github.com/AbubakerAfzal01/sql-practice/tree/main/Day-07) ── **● Day 08** ── [Day 09](https://github.com/AbubakerAfzal01/sql-practice/tree/main/Day-09) `▶`

<p align="center">
  <a href="https://github.com/AbubakerAfzal01/sql-practice">🎓 Course Home</a>
</p>

<p align="center">
  <a href="https://github.com/AbubakerAfzal01/">🏠 GitHub Profile</a>
</p>
