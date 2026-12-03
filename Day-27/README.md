# Day 27 - Views and Stored Procedures

## What You Will Learn
- Creating and using views
- Stored procedures with parameters
- Differences between views, procedures and functions
- Basics of permissions and reuse

## Key Definitions
- **View:** A saved SELECT query that behaves like a virtual table. It stores the query, not the data.
- **Stored procedure:** A saved set of T-SQL statements that can take parameters, contain logic and be executed by name.
- **Parameter:** A value passed to a procedure when it is called, written with @ (for example @DoctorID).
- **Variable:** A named storage for a value in T-SQL: DECLARE @x INT = 5;
- **User-defined function:** A saved routine that returns a value or a table and can be used inside queries.
- **SET NOCOUNT ON:** Stops SQL Server from sending 'rows affected' messages; good practice in procedures.
- **Encapsulation:** Hiding complex logic behind a simple name, so users call a view or procedure instead of raw tables.

## Syntax / Commands Practiced

```sql
CREATE OR ALTER VIEW v AS SELECT ...;
CREATE OR ALTER PROCEDURE usp_Name @p INT AS BEGIN ... END;
EXEC usp_Name @p = 1;
DECLARE @x INT = 5;
```

## Practice Tasks
1. Create a view of unpaid bills with patient names.
2. Create a procedure to book an appointment with parameters.
3. Create a procedure returning revenue between two dates.
4. Create a view of doctors with department name and appointment count.
5. Create or alter a procedure that returns a patient's appointments in a date range.

Write your answers in `practice.sql`. Check them with `solutions.sql` only after you have tried.

## Files in This Folder
- `README.md` - summary and key definitions
- `views-and-stored-procedures.txt` - detailed notes with explanations and examples
- `practice.sql` - the tasks, ready for your answers
- `solutions.sql` - model answers

## Key Takeaway
Views save queries, procedures save logic with parameters; both hide complexity and make reuse and security easier.
