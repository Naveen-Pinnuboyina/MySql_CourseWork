-- Day 20: Final project and interview practice
USE mysql20;

-- Q1. Third highest salary.
SELECT salary FROM (SELECT salary, DENSE_RANK() OVER (ORDER BY salary DESC) AS k FROM employees) t WHERE k = 3 LIMIT 1;

-- Q2. Find duplicate employee names.
SELECT name, COUNT(*) FROM employees GROUP BY name HAVING COUNT(*) > 1;
