# Library Management System (SQL Project)

A relational database project simulating a library's book, member, and loan management system. Built in MySQL to practice schema design, relationships, and real-world query writing.

## Overview

This project models a simple library system with four related tables:

- **Authors** — author details
- **Books** — book catalog, linked to authors
- **Members** — library members
- **Loans** — tracks which member borrowed which book, and when

## Files

- `schema.sql` — creates the database, tables, relationships, and inserts sample data
- `queries.sql` — 15 practice queries demonstrating joins, aggregates, subqueries, and window functions

## Key SQL Concepts Demonstrated

- Table design with primary/foreign keys
- One-to-many relationships (Author → Books, Member → Loans)
- INNER JOIN / LEFT JOIN
- Aggregate functions (`COUNT`, `SUM`, `AVG`)
- Subqueries (`IN`, `NOT IN`)
- Window functions (`RANK() OVER`)
- Date functions (`DATEDIFF`, `CURDATE`)
- Filtering, grouping, and sorting

## How to Run

1. Open MySQL Workbench (or any MySQL client)
2. Run `schema.sql` to create the database and populate sample data
3. Run `queries.sql` to explore the practice queries

## Example Query

```sql
-- Find the most borrowed book
SELECT b.title, COUNT(l.loan_id) AS times_borrowed
FROM Loans l
JOIN Books b ON l.book_id = b.book_id
GROUP BY b.book_id
ORDER BY times_borrowed DESC
LIMIT 1;
```

## Possible Extensions

- Add overdue fine calculation logic
- Add stored procedures for issuing/returning books
- Build a small Node.js/Express or Python backend on top of this schema
