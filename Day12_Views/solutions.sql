-- Day 12: Views
USE mysql20;

-- Q1. Create a view of total spend per customer.
CREATE OR REPLACE VIEW v_spend AS SELECT cust_id, SUM(amount) AS total FROM orders GROUP BY cust_id;

-- Q2. Read it, highest first.
SELECT * FROM v_spend ORDER BY total DESC;
