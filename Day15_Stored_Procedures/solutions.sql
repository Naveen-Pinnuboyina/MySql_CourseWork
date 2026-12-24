-- Day 15: Stored procedures
USE mysql20;

-- Q1. Procedure that returns employees earning above a given amount.
DROP PROCEDURE IF EXISTS above;
DELIMITER //
CREATE PROCEDURE above(IN p INT)
BEGIN
  SELECT * FROM employees WHERE salary > p;
END //
DELIMITER ;
CALL above(60000);
