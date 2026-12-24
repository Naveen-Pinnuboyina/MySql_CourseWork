-- Day 17: Triggers
USE mysql20;

DROP TABLE IF EXISTS acct, acct_log;
CREATE TABLE acct (id INT PRIMARY KEY, balance INT);
CREATE TABLE acct_log (id INT, old_bal INT, new_bal INT, changed_at DATETIME);
DELIMITER //
CREATE TRIGGER trg_acct_upd AFTER UPDATE ON acct FOR EACH ROW
BEGIN
  INSERT INTO acct_log VALUES (OLD.id, OLD.balance, NEW.balance, NOW());
END //
DELIMITER ;
INSERT INTO acct VALUES (1, 1000);
UPDATE acct SET balance = 800 WHERE id = 1;
SELECT * FROM acct_log;
