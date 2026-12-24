-- Day 19: Window functions and CTEs (MySQL 8+)
USE mysql20;

-- Q1. Top earner in each department.
WITH r AS (SELECT name, dept_id, salary, RANK() OVER (PARTITION BY dept_id ORDER BY salary DESC) AS k FROM employees WHERE dept_id IS NOT NULL)
SELECT * FROM r WHERE k = 1;

-- Q2. Numbers 1 to 10 using a recursive CTE.
WITH RECURSIVE n AS (SELECT 1 AS x UNION ALL SELECT x+1 FROM n WHERE x < 10) SELECT * FROM n;
