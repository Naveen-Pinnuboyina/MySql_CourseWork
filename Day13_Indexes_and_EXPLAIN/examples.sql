-- Day 13: Indexes and EXPLAIN
USE mysql20;

DROP TABLE IF EXISTS emp_idx;
CREATE TABLE emp_idx AS SELECT * FROM employees;
EXPLAIN SELECT * FROM emp_idx WHERE name = 'Asha';
CREATE INDEX idx_name ON emp_idx(name);
CREATE INDEX idx_dept_sal ON emp_idx(dept_id, salary);
EXPLAIN SELECT * FROM emp_idx WHERE name = 'Asha';
SHOW INDEX FROM emp_idx;
DROP INDEX idx_name ON emp_idx;
