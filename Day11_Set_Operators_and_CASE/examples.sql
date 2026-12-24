-- Day 11: UNION and CASE
USE mysql20;

SELECT name FROM employees UNION SELECT name FROM customers;
SELECT dept_id FROM employees UNION ALL SELECT dept_id FROM departments;
SELECT name, salary,
  CASE WHEN salary >= 80000 THEN 'High' WHEN salary >= 50000 THEN 'Medium' ELSE 'Low' END AS band
FROM employees;
SELECT SUM(CASE WHEN salary > 50000 THEN 1 ELSE 0 END) AS above_50k FROM employees;
