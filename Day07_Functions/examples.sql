-- Day 07: String, numeric and date functions
USE mysql20;

SELECT UPPER(name), LENGTH(name), SUBSTRING(name,1,3) FROM employees;
SELECT CONCAT(name, ' - ', salary) AS info FROM employees;
SELECT ROUND(salary/12, 2), MOD(emp_id, 2) FROM employees;
SELECT name, YEAR(hire_date), DATEDIFF(CURDATE(), hire_date) AS days_worked FROM employees;
SELECT DATE_FORMAT(hire_date, '%d-%b-%Y') FROM employees;
SELECT name, COALESCE(manager_id, 0) FROM employees;
