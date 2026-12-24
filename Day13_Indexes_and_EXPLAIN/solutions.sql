-- Day 13: Indexes and EXPLAIN
USE mysql20;

-- Q1. Add a unique index on emp_id.
CREATE UNIQUE INDEX idx_id ON emp_idx(emp_id);

-- Q2. Check the plan for a search by dept_id.
EXPLAIN SELECT * FROM emp_idx WHERE dept_id = 1;
