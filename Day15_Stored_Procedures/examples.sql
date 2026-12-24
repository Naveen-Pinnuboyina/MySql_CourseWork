-- Day 15: Stored procedures
USE mysql20;

DROP PROCEDURE IF EXISTS get_by_dept;
DELIMITER //
CREATE PROCEDURE get_by_dept(IN p_dept INT)
BEGIN
  SELECT * FROM employees WHERE dept_id = p_dept;
END //
DELIMITER ;
CALL get_by_dept(1);
DROP PROCEDURE IF EXISTS count_emp;
DELIMITER //
CREATE PROCEDURE count_emp(OUT total INT)
BEGIN
  SELECT COUNT(*) INTO total FROM employees;
END //
DELIMITER ;
CALL count_emp(@t);
SELECT @t;
