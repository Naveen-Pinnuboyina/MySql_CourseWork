-- Day 09: INNER, LEFT, RIGHT, CROSS, SELF joins
USE mysql20;

SELECT e.name, d.dept_name FROM employees e JOIN departments d ON e.dept_id = d.dept_id;
SELECT e.name, d.dept_name FROM employees e LEFT JOIN departments d ON e.dept_id = d.dept_id;
SELECT e.name, d.dept_name FROM employees e RIGHT JOIN departments d ON e.dept_id = d.dept_id;
SELECT e.name, m.name AS manager FROM employees e LEFT JOIN employees m ON e.manager_id = m.emp_id;
SELECT e.name, d.dept_name FROM employees e CROSS JOIN departments d;
