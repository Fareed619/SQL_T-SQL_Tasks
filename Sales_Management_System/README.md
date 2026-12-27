# T-SQL Practice – Business Reporting & Logic

## Overview

This repository contains a collection of **15 practical T-SQL tasks** designed to strengthen SQL Server programming skills through real-world business scenarios.

The tasks focus on using T-SQL to retrieve, manipulate, analyze, and summarize data. Rather than focusing only on writing basic queries, the exercises encourage you to think like a developer working with business data and building meaningful reports.

## What You Will Practice

By completing these tasks, you will gain practical experience with:

- **Variables and Data Types** – Declaring variables and using them to make queries more flexible.
- **Conditional Logic** – Using `IF`, `ELSE`, and `CASE` to apply business rules.
- **Built-in Functions** – Working with SQL Server functions for string, numeric, and date operations.
- **Date and Time Calculations** – Calculating durations, handling date boundaries, and working with `DATEADD`, `DATEDIFF`, and other date functions.
- **Aggregate Functions** – Using `COUNT`, `SUM`, `AVG`, `MIN`, and `MAX` to summarize business data.
- **NULL Handling** – Understanding how SQL Server handles `NULL` values and using functions such as `COALESCE` and `NULLIF`.
- **Joins and Subqueries** – Combining data from multiple tables and retrieving related information through subqueries.
- **CTEs and Query Organization** – Structuring complex queries into readable and manageable steps.
- **Business Reporting** – Building reports that calculate totals, averages, percentages, inventory values, and monthly performance indicators.
- **Data Analysis** – Comparing business results and extracting useful information from existing data.

## Repository Structure

```text
T-SQL-Practice/
│
├── T-SQL_Database_DDL.sql
├── T-SQL_Tasks.sql
├── T-SQL_Solution.sql
└── README.md
```

### 1. T-SQL_Database_DDL.sql

Contains the database structure and table definitions required for the exercises.

Start here to create the database tables and understand the relationships between the different entities.

### 2. T-SQL_Tasks.sql

Contains the 15 practice tasks.

Each task describes a business requirement that you should solve using T-SQL. Try to understand the requirement and write your own query before looking at the solutions.

### 3. T-SQL_Solution.sql

Contains my solutions to all 15 tasks.

Use this file to compare your approach with mine, understand alternative techniques, and identify areas where your queries can be improved.

## How to Use This Repository

1. Execute the statements in `DDL.sql` to create the required database structure.
2. Open `Tasks.sql` and start solving the exercises one by one.
3. Write your solutions independently before checking the answers.
4. Once you finish a task, compare your implementation with `Solution.sql`.
5. Try to understand not only whether the query works, but also why a particular T-SQL technique is suitable for the problem.

## Final Note

The goal of these exercises is not simply to memorize SQL syntax. It is to develop the ability to translate business requirements into clear, reliable, and maintainable T-SQL queries.

**Try to solve each task yourself first. The real learning happens when you work through the problem, make mistakes, and improve your solution.**
