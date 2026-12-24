-- Day 10: Subqueries
USE mysql20;

-- Q1. Employee(s) with the highest salary.
SELECT * FROM employees WHERE salary = (SELECT MAX(salary) FROM employees);

-- Q2. Customers with no orders.
SELECT * FROM customers c WHERE NOT EXISTS (SELECT 1 FROM orders o WHERE o.cust_id = c.cust_id);
