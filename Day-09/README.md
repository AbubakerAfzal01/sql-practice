# 🔗 Day 09 — INNER JOIN

<sub>PHASE 02 · SQL SERVER JOINS · DAY 09 OF 34</sub>

## 🎯 What You Will Learn

- Why data is split across tables and how `JOIN` brings it back together.
- Writing an `INNER JOIN` using the `ON` clause.
- Using table aliases.
- Joining three tables in a single query.

## 📚 Key Definitions

| Term | Definition |
|---|---|
| **JOIN** | Combines rows from two or more tables based on a related column. |
| **INNER JOIN** | Returns only the rows that have a matching record in both tables. |
| **ON Clause** | Defines the condition used to match rows between two tables, usually through a primary key and foreign key. |
| **Table Alias** | A short name given to a table in a query (e.g., `d`, `p`, `a`) to make queries shorter and avoid ambiguity. |
| **Ambiguous Column** | A column name that exists in more than one joined table; it must be qualified with the table name or alias. |
| **Normalization Link** | Data is split across tables to reduce repetition, and joins are used to retrieve related information together. |

## ⚙️ SQL Commands and Clauses

| Command | Purpose | Example |
|---|---|---|
| `INNER JOIN` | Returns matching rows from both tables. | `INNER JOIN Departments d` |
| `ON` | Specifies the matching condition. | `ON doc.DeptID = d.DeptID` |
| Table Alias | Provides a shorter table reference. | `Doctors doc` |
| Multiple JOINs | Combines data from three or more tables. | `JOIN Patients p ON ...` |

## 💻 Syntax / Commands Practiced

```sql
-- Join two tables
SELECT
    a.col,
    b.col
FROM TableA a
INNER JOIN TableB b
    ON a.key = b.key;

-- Join three tables
SELECT
    a.col,
    b.col,
    c.col
FROM TableA a
INNER JOIN TableB b
    ON a.key = b.key
INNER JOIN TableC c
    ON b.key = c.key;

-- INNER JOIN can also be written as JOIN
SELECT
    a.col,
    b.col
FROM TableA a
JOIN TableB b
    ON a.key = b.key;
```

## 📝 Practice Tasks

Complete the following exercises in `practice.sql`.

| # | Task |
|:-:|---|
| 01 | Display doctor names with their department names. |
| 02 | Display appointment ID, patient name, doctor name and appointment date. |
| 03 | Find Completed appointments along with the patient's city. |
| 04 | Find appointments with a fee above 2500 and display the doctor's name. |
| 05 | Calculate the number of Completed appointments per department. |

> **💡 Practice Rule:** Write your own answers first. Check them with `solutions.sql` only after you have tried.

## 📁 Files in This Folder

| File | Description |
|---|---|
| `README.md` | Summary and key definitions. |
| `inner-join.txt` | Detailed notes with explanations and examples. |
| `practice.sql` | Practice tasks, ready for your answers. |
| `solutions.sql` | Model answers for checking your work. |

## 🔑 Key Takeaway

`INNER JOIN` returns only matching rows from the joined tables. Always use table aliases to keep queries readable and specify the correct `ON` condition to connect related records.

---

[**📝 Practical Questions — DAY 09**](https://github.com/AbubakerAfzal01/sql-practice/blob/main/Day-09/practice.sql)　 [**💡 View Solutions — DAY 09**](https://github.com/AbubakerAfzal01/sql-practice/blob/main/Day-09/solutions.sql)

`◀` [Day 08](https://github.com/AbubakerAfzal01/sql-practice/tree/main/Day-08) ── **● Day 09** ── [Day 10](https://github.com/AbubakerAfzal01/sql-practice/tree/main/Day-10) `▶`

<p align="center">
  <a href="https://github.com/AbubakerAfzal01/sql-practice">🎓 Course Home</a>
</p>

<p align="center">
  <a href="https://github.com/AbubakerAfzal01/">🏠 GitHub Profile</a>
</p>
