-- Day 02: Data types and tables
USE mysql20;

-- Q1. Create a table books(id, title, price).
DROP TABLE IF EXISTS books;
CREATE TABLE books (id INT, title VARCHAR(100), price DECIMAL(8,2));

-- Q2. Add an author column to books.
ALTER TABLE books ADD author VARCHAR(50);

-- Q3. Delete the books table.
DROP TABLE books;
