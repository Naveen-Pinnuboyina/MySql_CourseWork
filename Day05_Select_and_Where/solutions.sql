-- Day 05: SELECT and WHERE
USE mysql20;

-- Q1. Employees hired after 2022-01-01.
SELECT * FROM employees WHERE hire_date > '2022-01-01';

-- Q2. Names ending with 'a'.
SELECT name FROM employees WHERE name LIKE '%a';

-- Q3. Employees with no department.
SELECT * FROM employees WHERE dept_id IS NULL;
