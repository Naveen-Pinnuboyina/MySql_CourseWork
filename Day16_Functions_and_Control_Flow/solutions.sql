-- Day 16: Stored functions and loops
USE mysql20;

-- Q1. Function that returns a 10% bonus.
DROP FUNCTION IF EXISTS bonus;
DELIMITER //
CREATE FUNCTION bonus(s DECIMAL(10,2)) RETURNS DECIMAL(10,2) DETERMINISTIC
BEGIN
  RETURN s * 0.10;
END //
DELIMITER ;
SELECT name, bonus(salary) FROM employees;
