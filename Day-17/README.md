# Day 17 - Essential Functions

## What You Will Learn
- String functions
- Date and time functions
- Numeric functions
- Converting data types with CAST and CONVERT

## Key Definitions
- **Function:** A built-in routine that takes input values and returns a value.
- **Scalar function:** A function that returns one value per row, such as UPPER or DATEDIFF.
- **CAST / CONVERT:** Change a value from one data type to another.
- **DATEDIFF:** Returns the number of date-part boundaries between two dates.
- **DATEADD:** Adds a number of date parts (days, months...) to a date.
- **Implicit conversion:** A conversion SQL Server does automatically, which can hurt performance or give surprises.

## Syntax / Commands Practiced

```sql
CONCAT(a, b, c)  UPPER()  LOWER()  LEN()  LEFT()  RIGHT()  SUBSTRING(s, start, length)  CHARINDEX(find, s)  REPLACE(s, old, new)  TRIM()
GETDATE()  DATEDIFF(part, start, end)  DATEADD(part, n, date)  YEAR()  MONTH()  DAY()  EOMONTH()  FORMAT(date, 'format')
ROUND(x, n)  CEILING()  FLOOR()  ABS()  CAST(x AS type)  CONVERT(type, x)
```

## Practice Tasks
1. Show each patient's age.
2. Appointments per month.
3. Average doctor salary rounded to the nearest 1000.
4. Patient labels like 'ALI RAZA - Bahawalpur'.
5. Doctors' years of service.

Write your answers in `practice.sql`. Check them with `solutions.sql` only after you have tried.

## Files in This Folder
- `README.md` - summary and key definitions
- `essential-functions.txt` - detailed notes with explanations and examples
- `practice.sql` - the tasks, ready for your answers
- `solutions.sql` - model answers

## Key Takeaway
Know the common string, date and numeric functions in their SQL Server names, and avoid wrapping filtered columns in functions.
