-- Day 18: Transactions and locking
USE mysql20;

-- Q1. Change a balance, then undo it.
START TRANSACTION;
UPDATE bank SET balance = 0 WHERE id = 1;
ROLLBACK;

-- Q2. Lock one row for update.
START TRANSACTION;
SELECT * FROM bank WHERE id = 1 FOR UPDATE;
COMMIT;
