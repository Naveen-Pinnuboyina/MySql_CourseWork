-- Day 08: Aggregates, GROUP BY, HAVING
USE mysql20;

SELECT COUNT(*), SUM(salary), AVG(salary), MIN(salary), MAX(salary) FROM employees;
SELECT dept_id, COUNT(*) AS total, AVG(salary) AS avg_sal FROM employees GROUP BY dept_id;
SELECT dept_id, COUNT(*) FROM employees GROUP BY dept_id HAVING COUNT(*) > 1;
SELECT dept_id, SUM(salary) FROM employees GROUP BY dept_id WITH ROLLUP;
