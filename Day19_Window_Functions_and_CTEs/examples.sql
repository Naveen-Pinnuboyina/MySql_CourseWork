-- Day 19: Window functions and CTEs (MySQL 8+)
USE mysql20;

SELECT name, dept_id, salary,
  ROW_NUMBER() OVER (PARTITION BY dept_id ORDER BY salary DESC) AS rn,
  DENSE_RANK() OVER (ORDER BY salary DESC) AS rnk
FROM employees;
SELECT order_id, amount, SUM(amount) OVER (ORDER BY order_date, order_id) AS running_total,
  LAG(amount) OVER (ORDER BY order_date, order_id) AS previous
FROM orders;
WITH avg_dept AS (SELECT dept_id, AVG(salary) AS a FROM employees GROUP BY dept_id)
SELECT e.name, e.salary, ad.a FROM employees e JOIN avg_dept ad ON e.dept_id = ad.dept_id;
WITH RECURSIVE tree AS (
  SELECT emp_id, name, 1 AS lvl FROM employees WHERE manager_id IS NULL
  UNION ALL
  SELECT e.emp_id, e.name, t.lvl + 1 FROM employees e JOIN tree t ON e.manager_id = t.emp_id
)
SELECT * FROM tree;
