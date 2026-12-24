-- Day 08: Aggregates, GROUP BY, HAVING
USE mysql20;

-- Q1. Highest salary per department.
SELECT dept_id, MAX(salary) FROM employees GROUP BY dept_id;

-- Q2. Departments with average salary above 60000.
SELECT dept_id, AVG(salary) FROM employees GROUP BY dept_id HAVING AVG(salary) > 60000;
