-- =========================================
-- Library Management System - Simple Project
-- =========================================

CREATE DATABASE IF NOT EXISTS library_db;
USE library_db;

-- Drop tables if they already exist (for re-running the script)
DROP TABLE IF EXISTS Loans;
DROP TABLE IF EXISTS Books;
DROP TABLE IF EXISTS Authors;
DROP TABLE IF EXISTS Members;

-- =========================================
-- Table: Authors
-- =========================================
CREATE TABLE Authors (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    country VARCHAR(50)
);

-- =========================================
-- Table: Books
-- =========================================
CREATE TABLE Books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    author_id INT,
    genre VARCHAR(50),
    published_year YEAR,
    copies_available INT DEFAULT 1,
    FOREIGN KEY (author_id) REFERENCES Authors(author_id)
);

-- =========================================
-- Table: Members
-- =========================================
CREATE TABLE Members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    join_date DATE
);

-- =========================================
-- Table: Loans (tracks who borrowed which book)
-- =========================================
CREATE TABLE Loans (
    loan_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT,
    member_id INT,
    loan_date DATE,
    return_date DATE,
    FOREIGN KEY (book_id) REFERENCES Books(book_id),
    FOREIGN KEY (member_id) REFERENCES Members(member_id)
);

-- =========================================
-- Sample Data: Authors
-- =========================================
INSERT INTO Authors (first_name, last_name, country) VALUES
('George', 'Orwell', 'United Kingdom'),
('Jane', 'Austen', 'United Kingdom'),
('Chinua', 'Achebe', 'Nigeria'),
('Haruki', 'Murakami', 'Japan'),
('Agatha', 'Christie', 'United Kingdom');

-- =========================================
-- Sample Data: Books
-- =========================================
INSERT INTO Books (title, author_id, genre, published_year, copies_available) VALUES
('1984', 1, 'Dystopian', 1949, 4),
('Animal Farm', 1, 'Political Satire', 1945, 3),
('Pride and Prejudice', 2, 'Romance', 1813, 2),
('Things Fall Apart', 3, 'Historical Fiction', 1958, 5),
('Norwegian Wood', 4, 'Literary Fiction', 1987, 2),
('Murder on the Orient Express', 5, 'Mystery', 1934, 3);

-- =========================================
-- Sample Data: Members
-- =========================================
INSERT INTO Members (first_name, last_name, email, join_date) VALUES
('Ravi', 'Kumar', 'ravi.kumar@example.com', '2024-01-15'),
('Priya', 'Sharma', 'priya.sharma@example.com', '2024-03-22'),
('Amit', 'Verma', 'amit.verma@example.com', '2024-05-10'),
('Sneha', 'Reddy', 'sneha.reddy@example.com', '2024-07-01');

-- =========================================
-- Sample Data: Loans
-- =========================================
INSERT INTO Loans (book_id, member_id, loan_date, return_date) VALUES
(1, 1, '2025-01-05', '2025-01-19'),
(3, 2, '2025-02-10', NULL),
(4, 3, '2025-03-01', '2025-03-15'),
(6, 4, '2025-04-12', NULL);
