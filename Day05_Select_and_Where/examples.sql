-- Day 05: SELECT and WHERE
USE mysql20;

SELECT * FROM employees;
SELECT name, salary AS monthly_salary FROM employees WHERE salary > 50000;
SELECT * FROM employees WHERE dept_id IN (1,2) AND salary BETWEEN 40000 AND 80000;
SELECT * FROM employees WHERE name LIKE 'A%';
SELECT * FROM employees WHERE manager_id IS NULL;
