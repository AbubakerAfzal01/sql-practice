# Day 01 — Setup & SELECT Basics

<sub>PHASE 01 · SQL SERVER FOUNDATIONS · DAY 01 OF 34</sub>

## What You Will Learn

- What a database is and why it is used.
- Difference between DBMS and RDBMS.
- Tables, rows, columns and the four main types of keys.
- The five categories of SQL commands (DDL, DML, DQL, DCL, TCL).
- Installing SQL Server and SSMS and loading the Hospital database.
- Reading data with `SELECT` and renaming columns with aliases.

## Key Definitions

| Term | Definition |
|---|---|
| **Data** | Raw facts such as a name, a number or a date. |
| **Database** | An organized collection of related data stored electronically so it can be easily accessed, managed and updated. |
| **DBMS** | Database Management System. Software that creates, stores, secures and retrieves data in a database. |
| **RDBMS** | Relational DBMS. A DBMS that stores data in related tables connected through keys. Examples: SQL Server, MySQL, PostgreSQL, Oracle. |
| **Table** | A structure that stores data about one kind of thing (for example Patients) in rows and columns. |
| **Row (Record / Tuple)** | One complete entry in a table, for example one patient. |
| **Column (Field / Attribute)** | One property stored for every row, for example City. |
| **SQL** | Structured Query Language. The standard language used to communicate with relational databases. |
| **T-SQL** | Transact-SQL. Microsoft's extension of SQL used in SQL Server. It adds variables, TRY...CATCH, TOP, procedures and more. |
| **Query** | A request written in SQL to read or change data. |
| **Primary Key (PK)** | A column (or set of columns) that uniquely identifies every row. It cannot be NULL and a table can have only one primary key constraint. |
| **Foreign Key (FK)** | A column that refers to a primary or unique key in another table. It creates the relationship between two tables. |
| **Unique Key** | A column or column combination whose values must be unique. A table can have many unique constraints; NULL behavior depends on the columns and constraint. |
| **Candidate Key** | Any minimal column or combination of columns that could serve as the primary key. One candidate key is chosen as the PK. |
| **SSMS** | SQL Server Management Studio. The graphical tool used to connect to SQL Server and run queries. |

## SQL Command Categories

| Category | Full Form | Purpose |
|---|---|---|
| **DDL** | Data Definition Language | Defines database structures. |
| **DML** | Data Manipulation Language | Inserts, updates and deletes data. |
| **DQL** | Data Query Language | Retrieves data. |
| **DCL** | Data Control Language | Manages database permissions. |
| **TCL** | Transaction Control Language | Manages database transactions. |

## Syntax / Commands Practiced

```sql
-- Select a database
USE HospitalDB;
GO

-- Retrieve all columns
SELECT * FROM table_name;

-- Retrieve specific columns
SELECT column1, column2
FROM table_name;

-- Rename columns using aliases
SELECT column AS alias
FROM table_name;

-- Single-line comment
-- Multi-line comment
/*
   Write your comment here
*/
```

## Practice Tasks

Complete the following exercises in `practice.sql`.

| # | Task |
|:--:|---|
| 01 | List all doctors. |
| 02 | Show only doctor name and specialization. |
| 03 | Show patient name and date of birth using friendly aliases (`Patient Name`, `Date of Birth`). |
| 04 | Run `SELECT *` on every table and write down the primary key and foreign keys of each table in your notes. |
| 05 | Count the patients. |

**Practice Rule:** Write your own answers first. Check them with `solutions.sql` only after you have tried.

## Files in This Folder

| File | Description |
|---|---|
| `README.md` | Summary and key definitions. |
| `setup-and-select-basics.txt` | Detailed notes with explanations and examples. |
| `practice.sql` | Practice tasks, ready for your answers. |
| `solutions.sql` | Model answers for checking your work. |

## Key Takeaway

A database is organized data; an RDBMS connects tables through keys; and `SELECT ... FROM` is the starting point of almost every query you will ever write.

---
⇒ [Practical Questions](https://github.com/AbubakerAfzal01/sql-practice/blob/main/Day-01/practice.sql)
<br>
⇒ [View Solutions](https://github.com/AbubakerAfzal01/sql-practice/blob/main/Day-01/solutions.sql)

**⬅️ Previous:** None  
<br>
**Current:** [Day 01](https://github.com/AbubakerAfzal01/sql-practice/edit/main/Day-01/) 
<br>
**Next:** [Day 02➡️](https://github.com/AbubakerAfzal01/sql-practice/tree/main/Day-02)
<br>
⇒ [🏠](https://github.com/AbubakerAfzal01/sql-practice)
