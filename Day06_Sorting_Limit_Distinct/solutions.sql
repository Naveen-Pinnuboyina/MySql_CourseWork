-- Day 06: ORDER BY, LIMIT, DISTINCT
USE mysql20;

-- Q1. Second highest salary.
SELECT DISTINCT salary FROM employees ORDER BY salary DESC LIMIT 1 OFFSET 1;

-- Q2. Two most recently hired employees.
SELECT * FROM employees ORDER BY hire_date DESC LIMIT 2;
