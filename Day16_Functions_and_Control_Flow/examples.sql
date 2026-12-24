-- Day 16: Stored functions and loops
USE mysql20;

DROP FUNCTION IF EXISTS annual;
DELIMITER //
CREATE FUNCTION annual(m DECIMAL(10,2)) RETURNS DECIMAL(12,2) DETERMINISTIC
BEGIN
  RETURN m * 12;
END //
DELIMITER ;
SELECT name, annual(salary) FROM employees;
DROP PROCEDURE IF EXISTS count_up;
DELIMITER //
CREATE PROCEDURE count_up(IN n INT)
BEGIN
  DECLARE i INT DEFAULT 1;
  DECLARE out_text VARCHAR(500) DEFAULT '';
  WHILE i <= n DO
    SET out_text = CONCAT(out_text, i, ' ');
    SET i = i + 1;
  END WHILE;
  SELECT out_text;
END //
DELIMITER ;
CALL count_up(5);
