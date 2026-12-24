-- Day 04: INSERT, UPDATE, DELETE
USE mysql20;

-- Q1. Insert a Pencil with id 4 and qty 20.
INSERT INTO items VALUES (4,'Pencil',20);

-- Q2. Double the qty of Pen.
UPDATE items SET qty = qty * 2 WHERE id = 1;

-- Q3. Delete items with qty below 8.
DELETE FROM items WHERE qty < 8;
