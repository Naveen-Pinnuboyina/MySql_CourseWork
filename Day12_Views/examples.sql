-- Day 12: Views
USE mysql20;

CREATE OR REPLACE VIEW v_emp AS
SELECT e.emp_id, e.name, d.dept_name, e.salary FROM employees e LEFT JOIN departments d ON e.dept_id = d.dept_id;
SELECT * FROM v_emp;
CREATE OR REPLACE VIEW v_high AS SELECT * FROM employees WHERE salary > 60000 WITH CHECK OPTION;
SELECT * FROM v_high;
DROP VIEW v_high;
