-- =========================================
-- Library Management System - Practice Queries
-- Run these after schema.sql has been executed
-- =========================================

USE library_db;

-- 1. List all books with their author's full name
SELECT b.title, CONCAT(a.first_name, ' ', a.last_name) AS author_name, b.genre
FROM Books b
JOIN Authors a ON b.author_id = a.author_id;

-- 2. Find all books currently on loan (not yet returned)
SELECT b.title, m.first_name, m.last_name, l.loan_date
FROM Loans l
JOIN Books b ON l.book_id = b.book_id
JOIN Members m ON l.member_id = m.member_id
WHERE l.return_date IS NULL;

-- 3. Count how many books each author has in the library
SELECT a.first_name, a.last_name, COUNT(b.book_id) AS total_books
FROM Authors a
LEFT JOIN Books b ON a.author_id = b.author_id
GROUP BY a.author_id
ORDER BY total_books DESC;

-- 4. Find members who have never borrowed a book
SELECT m.first_name, m.last_name
FROM Members m
LEFT JOIN Loans l ON m.member_id = l.member_id
WHERE l.loan_id IS NULL;

-- 5. Total number of copies available per genre
SELECT genre, SUM(copies_available) AS total_copies
FROM Books
GROUP BY genre
ORDER BY total_copies DESC;

-- 6. Find the most borrowed book (by number of loan records)
SELECT b.title, COUNT(l.loan_id) AS times_borrowed
FROM Loans l
JOIN Books b ON l.book_id = b.book_id
GROUP BY b.book_id
ORDER BY times_borrowed DESC
LIMIT 1;

-- 7. Members who joined in the last 6 months (relative to a fixed date, adjust as needed)
SELECT first_name, last_name, join_date
FROM Members
WHERE join_date >= '2024-01-01';

-- 8. Average number of copies available per book
SELECT ROUND(AVG(copies_available), 2) AS avg_copies
FROM Books;

-- 9. Books published before 1950
SELECT title, published_year
FROM Books
WHERE published_year < 1950
ORDER BY published_year;

-- 10. Loan duration (in days) for returned books
SELECT b.title, m.first_name, m.last_name,
       DATEDIFF(l.return_date, l.loan_date) AS days_borrowed
FROM Loans l
JOIN Books b ON l.book_id = b.book_id
JOIN Members m ON l.member_id = m.member_id
WHERE l.return_date IS NOT NULL;

-- 11. Subquery: Books that have been borrowed at least once
SELECT title
FROM Books
WHERE book_id IN (SELECT DISTINCT book_id FROM Loans);

-- 12. Authors from the United Kingdom, along with their book count
SELECT a.first_name, a.last_name, COUNT(b.book_id) AS book_count
FROM Authors a
JOIN Books b ON a.author_id = b.author_id
WHERE a.country = 'United Kingdom'
GROUP BY a.author_id;

-- 13. Rank books by copies available using a window function
SELECT title, copies_available,
       RANK() OVER (ORDER BY copies_available DESC) AS availability_rank
FROM Books;

-- 14. Find overdue loans (assuming a 14-day loan period, not yet returned)
SELECT b.title, m.first_name, m.last_name, l.loan_date,
       DATEDIFF(CURDATE(), l.loan_date) AS days_out
FROM Loans l
JOIN Books b ON l.book_id = b.book_id
JOIN Members m ON l.member_id = m.member_id
WHERE l.return_date IS NULL
  AND DATEDIFF(CURDATE(), l.loan_date) > 14;

-- 15. Books never borrowed
SELECT title
FROM Books
WHERE book_id NOT IN (SELECT DISTINCT book_id FROM Loans);
