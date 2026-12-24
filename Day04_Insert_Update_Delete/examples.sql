-- Day 04: INSERT, UPDATE, DELETE
USE mysql20;

DROP TABLE IF EXISTS items;
CREATE TABLE items (id INT PRIMARY KEY, name VARCHAR(30), qty INT);
INSERT INTO items VALUES (1,'Pen',10), (2,'Book',5), (3,'Bag',2);
UPDATE items SET qty = qty + 5 WHERE id = 1;
DELETE FROM items WHERE id = 3;
INSERT INTO items VALUES (2,'Book',7) ON DUPLICATE KEY UPDATE qty = 7;
SELECT * FROM items;
