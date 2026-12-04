#  Day 02 — WHERE Filtering

<sub>PHASE 01 · SQL SERVER FOUNDATIONS · DAY 02 OF 34</sub>

##  What You Will Learn

- Filtering rows using the `WHERE` clause.
- Comparison operators: `=`, `<>`, `>`, `<`, `>=`, `<=`.
- Logical operators: `AND`, `OR`, `NOT`.
- Understanding operator precedence and why brackets matter.
- Writing text and date values correctly in SQL queries.

##  Key Definitions

| Term | Definition |
|---|---|
| **WHERE Clause** | Filters rows based on a specified condition. Only rows for which the condition evaluates to TRUE are returned. |
| **Predicate** | A condition that evaluates to TRUE, FALSE or UNKNOWN, such as `Salary > 200000`. |
| **Comparison Operator** | Compares two values using operators such as `=`, `<>`, `>`, `<`, `>=`, `<=`. |
| **Logical Operator** | Combines or reverses conditions using `AND`, `OR` and `NOT`. |
| **Operator Precedence** | Determines the order in which conditions are evaluated. In SQL Server, `NOT` is evaluated before `AND`, and `AND` before `OR`. |
| **Literal** | A fixed value written directly in a query, such as `'Lahore'`, `25000` or `'2026-01-31'`. |

##  SQL Command Categories

| Operator | Purpose | Example |
|---|---|---|
| `=` | Equal to | `Gender = 'Female'` |
| `<>` | Not equal to | `City <> 'Lahore'` |
| `>` | Greater than | `Salary > 50000` |
| `<` | Less than | `Age < 30` |
| `>=` | Greater than or equal to | `Fee >= 2500` |
| `<=` | Less than or equal to | `Age <= 40` |
| `AND` | Both conditions must be TRUE | `Gender = 'Female' AND City = 'Lahore'` |
| `OR` | At least one condition must be TRUE | `City = 'Lahore' OR City = 'Karachi'` |
| `NOT` | Reverses a condition | `NOT Gender = 'Male'` |

##  Syntax / Commands Practiced

```sql
-- Basic filtering
SELECT cols
FROM table_name
WHERE condition;

-- Comparison operator
WHERE a = 1;

-- AND operator
WHERE a = 1 AND b > 5;

-- OR operator
WHERE a = 1 OR b = 2;

-- NOT operator
WHERE NOT a = 1;

-- Combining conditions with brackets
WHERE (a = 1 OR b = 2) AND c = 3;
```

##  Practice Tasks

Complete the following exercises in `practice.sql`.

| # | Task |
|:--:|---|
| 01 | Find all female patients. |
| 02 | Find doctors hired after `2018-01-01`. |
| 03 | Find patients from Lahore OR Karachi. |
| 04 | Find female patients from Lahore or Karachi (use brackets). |
| 05 | Find completed appointments with a fee above 2500. |

**Practice Rule:** Write your own answers first. Check them with `solutions.sql` only after you have tried.

## 📁 Files in This Folder

| File | Description |
|---|---|
| `README.md` | Summary and key definitions. |
| `where-filtering.txt` | Detailed notes with explanations and examples. |
| `practice.sql` | Practice tasks, ready for your answers. |
| `solutions.sql` | Model answers for checking your work. |

##  Key Takeaway

The `WHERE` clause filters rows based on conditions. Text and date values should be written using single quotes, and brackets help control `AND` / `OR` precedence to ensure your query returns the correct results.

---

⇒ [Practical Questions](https://github.com/AbubakerAfzal01/sql-practice/blob/main/Day-02/practice.sql)

⇒ [View Solutions](https://github.com/AbubakerAfzal01/sql-practice/blob/main/Day-02/solutions.sql)

**⬅️ Previous:** [Day 01](https://github.com/AbubakerAfzal01/sql-practice/tree/main/Day-01)

**Current:** [Day 02](https://github.com/AbubakerAfzal01/sql-practice/tree/main/Day-02)

**Next:** [Day 03 ➡️](https://github.com/AbubakerAfzal01/sql-practice/tree/main/Day-03)

⇒ [🏠 Course Home](https://github.com/AbubakerAfzal01/sql-practice)
