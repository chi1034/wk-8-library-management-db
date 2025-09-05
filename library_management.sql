-- 📚 Library Management Database

-- Drop existing database (safe reset for testing)
DROP DATABASE IF EXISTS library_db;

-- Create Database
CREATE DATABASE library_db;
USE library_db;

-- Authors Table
CREATE TABLE Authors (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE
);

-- Books Table
CREATE TABLE Books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    isbn VARCHAR(20) UNIQUE NOT NULL,
    published_year YEAR,
    genre VARCHAR(50),
    author_id INT,
    FOREIGN KEY (author_id) REFERENCES Authors(author_id)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- Members Table
CREATE TABLE Members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    join_date DATE DEFAULT (CURRENT_DATE)
);

-- Loans Table
CREATE TABLE Loans (
    loan_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT,
    member_id INT,
    loan_date DATE DEFAULT (CURRENT_DATE),
    return_date DATE,
    due_date DATE NOT NULL,
    FOREIGN KEY (book_id) REFERENCES Books(book_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (member_id) REFERENCES Members(member_id)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- Insert Sample Data

-- Authors
INSERT INTO Authors (name, email) VALUES
('Chinua Achebe', 'achebe@example.com'),
('Chimamanda Ngozi Adichie', 'chimamanda@example.com'),
('George Orwell', 'orwell@example.com'),
('J.K. Rowling', 'rowling@example.com');

-- Books
INSERT INTO Books (title, isbn, published_year, genre, author_id) VALUES
('Things Fall Apart', '9780385474542', 1958, 'Fiction', 1),
('Half of a Yellow Sun', '9781400095209', 2006, 'Historical Fiction', 2),
('1984', '9780451524935', 1949, 'Dystopian', 3),
('Harry Potter and the Sorcerer''s Stone', '9780439708180', 1997, 'Fantasy', 4);

-- Members
INSERT INTO Members (name, email, phone, join_date) VALUES
('John Doe', 'john.doe@example.com', '08012345678', '2024-01-15'),
('Jane Smith', 'jane.smith@example.com', '08023456789', '2024-03-10'),
('Michael Johnson', 'michael.j@example.com', '08034567890', '2024-05-20');

-- Loans
INSERT INTO Loans (book_id, member_id, loan_date, due_date, return_date) VALUES
(1, 1, '2024-09-01', '2024-09-15', '2024-09-12'),
(2, 2, '2024-09-05', '2024-09-20', NULL),
(3, 3, '2024-09-07', '2024-09-21', NULL),
(4, 1, '2024-09-10', '2024-09-24', NULL);

-- Example Queries (Reports)

-- 1. List all books with their authors
SELECT b.title, b.genre, a.name AS author
FROM Books b
JOIN Authors a ON b.author_id = a.author_id;

-- 2. Show all borrowed books and who borrowed them
SELECT m.name AS member, b.title, l.loan_date, l.due_date, l.return_date
FROM Loans l
JOIN Members m ON l.member_id = m.member_id
JOIN Books b ON l.book_id = b.book_id;

-- 3. Find overdue books
SELECT m.name AS member, b.title, l.due_date
FROM Loans l
JOIN Members m ON l.member_id = m.member_id
JOIN Books b ON l.book_id = b.book_id
WHERE l.return_date IS NULL AND l.due_date < CURDATE();

-- 4. Count how many books each author has
SELECT a.name AS author, COUNT(b.book_id) AS total_books
FROM Authors a
LEFT JOIN Books b ON a.author_id = b.author_id
GROUP BY a.name;
