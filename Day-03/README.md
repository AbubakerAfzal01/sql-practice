#  Day 03 — ORDER BY and TOP

<sub>PHASE 01 · SQL SERVER FOUNDATIONS · DAY 03 OF 34</sub>

##  What You Will Learn

- Sorting query results using `ORDER BY` with `ASC` and `DESC`.
- Sorting data using more than one column.
- Limiting rows with `TOP`.
- Understanding `TOP PERCENT` and `WITH TIES`.
- Why `ORDER BY` is important when using `TOP`.

##  Key Definitions

| Term | Definition |
|---|---|
| **ORDER BY** | Sorts the result set by one or more columns. It is logically processed after the other main query clauses. |
| **ASC / DESC** | `ASC` sorts in ascending order (small to large, A to Z) and is the default. `DESC` sorts in descending order (large to small, Z to A). |
| **TOP (n)** | SQL Server clause used to return only the first specified number of rows from a result set. |
| **TOP PERCENT** | Returns the first specified percentage of rows from a result set. |
| **WITH TIES** | Used with `TOP` and `ORDER BY` to include additional rows that have the same ordering value as the last selected row. |
| **Result Set** | The rows and columns returned after executing a SQL query. |

##  SQL Command Categories

| Command | Purpose | Example |
|---|---|---|
| `ORDER BY` | Sorts query results. | `ORDER BY Salary` |
| `ASC` | Sorts in ascending order. | `ORDER BY Salary ASC` |
| `DESC` | Sorts in descending order. | `ORDER BY Salary DESC` |
| `TOP (n)` | Limits the number of returned rows. | `SELECT TOP (5) *` |
| `TOP PERCENT` | Returns a percentage of rows. | `SELECT TOP (10) PERCENT *` |
| `WITH TIES` | Includes rows tied with the last selected row. | `TOP (3) WITH TIES` |

##  Syntax / Commands Practiced

```sql
-- Sort in ascending or descending order
SELECT cols
FROM table_name
ORDER BY column_name ASC;

-- Sort using multiple columns
SELECT cols
FROM table_name
ORDER BY column1 ASC, column2 DESC;

-- Return the top 5 rows
SELECT TOP (5) cols
FROM table_name
ORDER BY column_name DESC;

-- Return the top 10 percent of rows
SELECT TOP (10) PERCENT cols
FROM table_name
ORDER BY column_name DESC;

-- Include rows with tied values
SELECT TOP (3) WITH TIES cols
FROM table_name
ORDER BY column_name DESC;
```

##  Practice Tasks

Complete the following exercises in `practice.sql`.

| # | Task |
|:--:|---|
| 01 | Find the top 3 highest-paid doctors. |
| 02 | Display patients sorted by date of birth, oldest first. |
| 03 | Find the top 5 most expensive appointments. |
| 04 | Sort patients by City (A–Z), then by name (Z–A). |
| 05 | Find the top 2 doctors by salary, including ties. |

**Practice Rule:** Write your own answers first. Check them with `solutions.sql` only after you have tried.

## 📁 Files in This Folder

| File | Description |
|---|---|
| `README.md` | Summary and key definitions. |
| `order-by-and-top.txt` | Detailed notes with explanations and examples. |
| `practice.sql` | Practice tasks, ready for your answers. |
| `solutions.sql` | Model answers for checking your work. |

##  Key Takeaway

`ORDER BY` controls the sorting of query results, while `TOP` controls how many rows are returned. Always use `ORDER BY` with `TOP` when you need predictable results. For tied values, `WITH TIES` ensures that matching rows are also included.

---

⇒ [Practical Questions](https://github.com/AbubakerAfzal01/sql-practice/blob/main/Day-03/practice.sql)

⇒ [View Solutions](https://github.com/AbubakerAfzal01/sql-practice/blob/main/Day-03/solutions.sql)

**⬅️ Previous:** [Day 02](https://github.com/AbubakerAfzal01/sql-practice/tree/main/Day-02)

**Current:** [Day 03](https://github.com/AbubakerAfzal01/sql-practice/tree/main/Day-03)

**Next:** [Day 04 ➡️](https://github.com/AbubakerAfzal01/sql-practice/tree/main/Day-04)

⇒ [🏠 Course Home](https://github.com/AbubakerAfzal01/sql-practice)
