-- Day 06: ORDER BY, LIMIT, DISTINCT
USE mysql20;

SELECT * FROM employees ORDER BY salary DESC;
SELECT * FROM employees ORDER BY dept_id, salary DESC;
SELECT * FROM employees ORDER BY salary DESC LIMIT 3;
SELECT * FROM employees ORDER BY emp_id LIMIT 3 OFFSET 3;
SELECT DISTINCT dept_id FROM employees;
