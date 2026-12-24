-- Day 10: Subqueries
USE mysql20;

SELECT * FROM employees WHERE salary > (SELECT AVG(salary) FROM employees);
SELECT * FROM employees WHERE dept_id IN (SELECT dept_id FROM departments WHERE city = 'Hyderabad');
SELECT * FROM employees e WHERE salary > (SELECT AVG(salary) FROM employees x WHERE x.dept_id = e.dept_id);
SELECT * FROM customers c WHERE EXISTS (SELECT 1 FROM orders o WHERE o.cust_id = c.cust_id);
