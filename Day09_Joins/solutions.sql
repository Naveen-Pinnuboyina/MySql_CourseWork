-- Day 09: INNER, LEFT, RIGHT, CROSS, SELF joins
USE mysql20;

-- Q1. Departments with no employees.
SELECT d.dept_name FROM departments d LEFT JOIN employees e ON d.dept_id = e.dept_id WHERE e.emp_id IS NULL;

-- Q2. Each customer's total order amount.
SELECT c.name, COALESCE(SUM(o.amount),0) AS total FROM customers c LEFT JOIN orders o ON c.cust_id = o.cust_id GROUP BY c.cust_id, c.name;
