# SQL Server Practical Course

A 30-day hands-on SQL course plus a 4-day Hospital Database capstone, using Microsoft SQL Server (T-SQL) and SSMS.

Days 1-30 have a README with definitions, a detailed notes file, a practice file and model solutions. The four-day capstone has runnable starter deliverables. The lessons use HospitalDB.

Status: Not started - 0/34 days

## Course Structure

| Phase | Days | Focus |
|---|---|---|
| SQL Fundamentals | 01-08 | SELECT, filtering, sorting, aggregates, GROUP BY, HAVING, DISTINCT |
| Joins and Combining Data | 09-14 | INNER, LEFT, RIGHT, FULL, SELF, CROSS joins, multi-table joins, UNION/INTERSECT/EXCEPT |
| Expressions and Data Definition | 15-20 | NULL handling, CASE, functions, data types, constraints, DML, integrity |
| Database Design | 21-23 | ER diagrams, normalization (1NF-3NF, BCNF bonus), practical ERD |
| Advanced SQL | 24-26 | Subqueries, CTEs, window functions |
| Programmability and Performance | 27-29 | Views, stored procedures, transactions and ACID, indexing, execution plans |
| Revision | 30 | Revision and final assessment |
| Hospital Capstone | 31-34 | Schema, data, queries, report |

## Progress

| Day | Topic | Status |
|---|---|---|
| 01 | Setup and SELECT Basics | Not started |
| 02 | WHERE Filtering | Not started |
| 03 | ORDER BY and TOP | Not started |
| 04 | LIKE, IN, BETWEEN and Paging | Not started |
| 05 | Aggregate Functions | Not started |
| 06 | GROUP BY | Not started |
| 07 | HAVING and Order of Execution | Not started |
| 08 | DISTINCT and Mixed Practice | Not started |
| 09 | INNER JOIN | Not started |
| 10 | LEFT JOIN | Not started |
| 11 | RIGHT JOIN | Not started |
| 12 | FULL OUTER JOIN | Not started |
| 13 | SELF JOIN and CROSS JOIN | Not started |
| 14 | Multi-Table Joins and Set Operators | Not started |
| 15 | NULL Handling | Not started |
| 16 | CASE Expressions | Not started |
| 17 | Essential Functions | Not started |
| 18 | Data Types and Constraints | Not started |
| 19 | INSERT, UPDATE and DELETE | Not started |
| 20 | Integrity Exercises | Not started |
| 21 | ER Diagrams and First Normal Form | Not started |
| 22 | Second and Third Normal Form | Not started |
| 23 | Practical ERD: Extending the Hospital Schema | Not started |
| 24 | Subqueries | Not started |
| 25 | Common Table Expressions (CTEs) | Not started |
| 26 | Window Functions | Not started |
| 27 | Views and Stored Procedures | Not started |
| 28 | Transactions and ACID | Not started |
| 29 | Indexing and Execution Plans | Not started |
| 30 | Revision and Final Assessment | Not started |
| 31 | Capstone - Schema Design | Not started |
| 32 | Capstone - Data Loading | Not started |
| 33 | Capstone - Queries, Views, Procedures and Indexes | Not started |
| 34 | Capstone - Report and Polish | Not started |

Current Progress: 0 / 34 days completed

## What You Will Be Able To Do

- Write SELECT queries with filtering, sorting, grouping and aggregation
- Combine data from many tables with every type of join and set operator
- Handle NULLs, use CASE and the essential string, date and numeric functions
- Create tables with the right data types and constraints and change data safely
- Design a database: ER diagrams and normalization up to 3NF
- Use subqueries, CTEs and window functions for analysis
- Build views and stored procedures, and control changes with transactions
- Speed up queries with indexes and read execution plans
- Deliver a complete database project from schema to report

## How To Start

1. Install SQL Server (Developer or Express) and SSMS.
2. Run Hospital-Database/01_schema.sql, then 02_sample_data.sql.
3. Open Day-01 and read README.md, then the notes .txt file.
4. Write your answers in practice.sql and compare with solutions.sql.
5. Update the Progress table when a day is complete.

## Repository Structure

```text
sql-server-practice/
|
|-- README.md
|
|-- CHANGELOG.md
|
|-- .gitignore
|
|-- Hospital-Database/
|   |-- 01_schema.sql
|   |-- 02_sample_data.sql
|   |-- README.md
|
|-- Day-01/
|   |-- README.md
|   |-- setup-and-select-basics.txt
|   |-- practice.sql
|   |-- solutions.sql
|
|-- Day-02/
|   |-- README.md
|   |-- where-filtering.txt
|   |-- practice.sql
|   |-- solutions.sql
|
|-- Day-03/
|   |-- README.md
|   |-- order-by-and-top.txt
|   |-- practice.sql
|   |-- solutions.sql
|
|-- Day-04/
|   |-- README.md
|   |-- like-in-between-and-paging.txt
|   |-- practice.sql
|   |-- solutions.sql
|
|-- Day-05/
|   |-- README.md
|   |-- aggregate-functions.txt
|   |-- practice.sql
|   |-- solutions.sql
|
|-- Day-06/
|   |-- README.md
|   |-- group-by.txt
|   |-- practice.sql
|   |-- solutions.sql
|
|-- Day-07/
|   |-- README.md
|   |-- having-and-order-of-execution.txt
|   |-- practice.sql
|   |-- solutions.sql
|
|-- Day-08/
|   |-- README.md
|   |-- distinct-and-mixed-practice.txt
|   |-- practice.sql
|   |-- solutions.sql
|
|-- Day-09/
|   |-- README.md
|   |-- inner-join.txt
|   |-- practice.sql
|   |-- solutions.sql
|
|-- Day-10/
|   |-- README.md
|   |-- left-join.txt
|   |-- practice.sql
|   |-- solutions.sql
|
|-- Day-11/
|   |-- README.md
|   |-- right-join.txt
|   |-- practice.sql
|   |-- solutions.sql
|
|-- Day-12/
|   |-- README.md
|   |-- full-outer-join.txt
|   |-- practice.sql
|   |-- solutions.sql
|
|-- Day-13/
|   |-- README.md
|   |-- self-join-and-cross-join.txt
|   |-- practice.sql
|   |-- solutions.sql
|
|-- Day-14/
|   |-- README.md
|   |-- multi-table-joins-and-set-operators.txt
|   |-- practice.sql
|   |-- solutions.sql
|
|-- Day-15/
|   |-- README.md
|   |-- null-handling.txt
|   |-- practice.sql
|   |-- solutions.sql
|
|-- Day-16/
|   |-- README.md
|   |-- case-expressions.txt
|   |-- practice.sql
|   |-- solutions.sql
|
|-- Day-17/
|   |-- README.md
|   |-- essential-functions.txt
|   |-- practice.sql
|   |-- solutions.sql
|
|-- Day-18/
|   |-- README.md
|   |-- data-types-and-constraints.txt
|   |-- practice.sql
|   |-- solutions.sql
|
|-- Day-19/
|   |-- README.md
|   |-- insert-update-and-delete.txt
|   |-- practice.sql
|   |-- solutions.sql
|
|-- Day-20/
|   |-- README.md
|   |-- integrity-exercises.txt
|   |-- practice.sql
|   |-- solutions.sql
|
|-- Day-21/
|   |-- README.md
|   |-- er-diagrams-and-first-normal-form.txt
|   |-- practice.sql
|   |-- solutions.sql
|
|-- Day-22/
|   |-- README.md
|   |-- second-and-third-normal-form.txt
|   |-- practice.sql
|   |-- solutions.sql
|
|-- Day-23/
|   |-- README.md
|   |-- practical-erd-extending-the-hospital-schema.txt
|   |-- practice.sql
|   |-- solutions.sql
|
|-- Day-24/
|   |-- README.md
|   |-- subqueries.txt
|   |-- practice.sql
|   |-- solutions.sql
|
|-- Day-25/
|   |-- README.md
|   |-- common-table-expressions-ctes.txt
|   |-- practice.sql
|   |-- solutions.sql
|
|-- Day-26/
|   |-- README.md
|   |-- window-functions.txt
|   |-- practice.sql
|   |-- solutions.sql
|
|-- Day-27/
|   |-- README.md
|   |-- views-and-stored-procedures.txt
|   |-- practice.sql
|   |-- solutions.sql
|
|-- Day-28/
|   |-- README.md
|   |-- transactions-and-acid.txt
|   |-- practice.sql
|   |-- solutions.sql
|
|-- Day-29/
|   |-- README.md
|   |-- indexing-and-execution-plans.txt
|   |-- practice.sql
|   |-- solutions.sql
|
|-- Day-30/
|   |-- README.md
|   |-- revision-and-final-assessment.txt
|   |-- practice.sql
|   |-- solutions.sql
|   |-- Assessment.md
|
|-- Day-31/
|   |-- README.md
|   |-- capstone-schema-design.txt
|   |-- schema.sql
|   |-- work.sql
|
|-- Day-32/
|   |-- README.md
|   |-- capstone-data-loading.txt
|   |-- data.sql
|   |-- work.sql
|
|-- Day-33/
|   |-- README.md
|   |-- capstone-queries-views-procedures-and-indexes.txt
|   |-- queries.sql
|   |-- work.sql
|
|-- Day-34/
|   |-- README.md
|   |-- capstone-report-and-polish.txt
|   |-- work.sql
|   |-- report-template.md
|   |-- report.md
|
|-- Resources/
    |-- SQL_Server_Cheatsheet.md
    |-- Interview_Questions.md
    |-- Glossary.md
    |-- Extended_Topics.md
```

Days 1-30 include:
- A README.md with what you will learn, key definitions, syntax and practice tasks
- A .txt file with detailed notes, examples, common mistakes and interview questions
- practice.sql for your answers and solutions.sql with model answers

The capstone has runnable starter deliverables named `schema.sql`, `data.sql`, and `queries.sql`; the `work.sql` files remain as day-by-day checklists.

## Daily Workflow

Learn -> Practice -> Check -> Document -> Review

Suggested time: about 2-3 hours per core-course day, including concept study, examples, five short tasks and a recap. The added quick drills are intended to take about 5-10 minutes each. Capstone time varies with the ERD, screenshots, and report; split that work into sessions rather than rushing it.

## Tools

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- Visual Studio Code (for notes)
- draw.io or dbdiagram.io (for ERDs)
- Git and GitHub (optional, for publishing your work)

## Quality and Self-Check Guide

- Each practice task has a matching model answer in `solutions.sql`; try the task before opening it.
- Record the returned column names and approximate row count. A syntactically valid query can still have the wrong result.
- Use `SELECT` to verify `UPDATE` and `DELETE` targets before running the change.
- The course's fixed reference date is `2026-12-31` for any exact-age or dated-duration example. This keeps samples deterministic.
- Capstone deliverables are in Day 31-34. Do not consider a capstone task complete until its SQL and self-check queries run on a fresh database.
- The model-query result is the expected output for each SQL exercise; compare the full row set and column names, not only a row count. Where a fixed row count is especially useful, the solution comments state it.
- Optional topics beyond the 34-day plan are in `Resources/Extended_Topics.md`; they are not required to complete the course.
