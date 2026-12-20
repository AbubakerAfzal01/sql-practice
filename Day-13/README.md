# 🔀 Day 13 — SELF JOIN and CROSS JOIN

<sub>PHASE 02 · SQL SERVER JOINS · DAY 13 OF 34</sub>

## 📚 What You Will Learn

- Joining a table to itself using `SELF JOIN`.
- Understanding hierarchical relationships, such as doctors and supervisors.
- Generating a Cartesian product using `CROSS JOIN`.
- Creating combinations using a `VALUES` table value constructor.
- Understanding when and why to use `SELF JOIN` and `CROSS JOIN`.

## 📖 Key Definitions

| Term | Definition |
|---|---|
| **SELF JOIN** | A join in which a table is joined with itself using two different aliases. |
| **Hierarchy** | A relationship in which rows are connected to other rows of the same table, such as employees and managers. |
| **CROSS JOIN** | Returns every possible combination of rows from two tables, producing a Cartesian product. |
| **Cartesian Product** | The set of all possible pairs formed by combining elements from two sets. |
| **Table Value Constructor** | The `VALUES` syntax used to create a small temporary table of specified rows inside a query. |
| **Table Alias** | An alternative name assigned to a table to reference it more easily within a query. |

## ⚙️ SQL Joins and Commands

| Join / Clause | Purpose | Example |
|---|---|---|
| `SELF JOIN` | Joins a table with itself. | `Emp e JOIN Emp m ON e.ManagerID = m.EmpID` |
| `INNER JOIN` | Returns matching records from both table references. | `A INNER JOIN B ON A.ID = B.ID` |
| `LEFT JOIN` | Keeps all rows from the left table reference. | `A LEFT JOIN B ON A.ID = B.ID` |
| `CROSS JOIN` | Generates every possible combination of rows. | `A CROSS JOIN B` |
| `VALUES` | Creates a set of specified rows. | `VALUES ('a'), ('b')` |
| `AS` | Assigns an alias to a table or derived table. | `AS t(col)` |

## 💻 Syntax / Commands Practiced

```sql
-- SELF JOIN: Doctor and Supervisor
SELECT
    e.Name AS Doctor,
    m.Name AS Supervisor
FROM Emp e
LEFT JOIN Emp m
    ON e.ManagerID = m.EmpID;

-- CROSS JOIN: All combinations
SELECT *
FROM A
CROSS JOIN B;

-- CROSS JOIN with a VALUES list
SELECT *
FROM Doctors d
CROSS JOIN (VALUES ('Active'), ('Inactive')) AS t(Status);
```

## 📝 Practice Tasks

Complete the following exercises in `practice.sql`.

| # | Task |
|:-:|---|
| 01 | Display each doctor along with their supervisor's name using `SELF JOIN`. |
| 02 | Find pairs of doctors working in the same department without duplicate pairs. |
| 03 | Generate a Department × Status grid using `CROSS JOIN`. |
| 04 | Find doctors who are supervisors of at least one other doctor. |
| 05 | Count the total number of rows in the Department × Status grid. |

**Practice Rule:** Write your own answers first. Check them with `solutions.sql` only after you have tried.

## 📁 Files in This Folder

| File | Description |
|---|---|
| `README.md` | Summary and key definitions. |
| `self-join-and-cross-join.txt` | Detailed notes with explanations and examples. |
| `practice.sql` | Practice tasks, ready for your answers. |
| `solutions.sql` | Model answers for checking your work. |

## 💡 Key Takeaway

`SELF JOIN` allows a table to be joined with itself using different aliases, making it useful for hierarchical relationships and comparisons within the same table. `CROSS JOIN` generates every possible combination of rows from two sets. Use it deliberately because the resulting number of rows can grow quickly.

---

[**📝 Practical Questions DAY-13**](https://github.com/AbubakerAfzal01/sql-practice/blob/main/Day-13/practice.sql)　 [**💡 View Solutions DAY-13**](https://github.com/AbubakerAfzal01/sql-practice/blob/main/Day-13/solutions.sql)

`◀` [Day 12](https://github.com/AbubakerAfzal01/sql-practice/tree/main/Day-12) ── **● Day 13** ── [Day 14](https://github.com/AbubakerAfzal01/sql-practice/tree/main/Day-14) `▶`

<p align="center">
  <a href="https://github.com/AbubakerAfzal01/sql-practice">🎓 Course Home</a>
</p>

<p align="center">
  <a href="https://github.com/AbubakerAfzal01/">🏠 GitHub Profile</a>
</p>
