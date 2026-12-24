-- Day 17: Triggers
USE mysql20;

-- Q1. Block negative balances with a trigger.
DROP TRIGGER IF EXISTS trg_neg;
DELIMITER //
CREATE TRIGGER trg_neg BEFORE UPDATE ON acct FOR EACH ROW
BEGIN
  IF NEW.balance < 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Negative balance';
  END IF;
END //
DELIMITER ;
