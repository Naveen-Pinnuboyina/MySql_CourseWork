-- Day 20: Final project and interview practice
USE mysql20;

CREATE OR REPLACE VIEW sales_report AS
SELECT c.cust_id, c.name, c.city, COUNT(o.order_id) AS orders_count, COALESCE(SUM(o.amount),0) AS total
FROM customers c LEFT JOIN orders o ON c.cust_id = o.cust_id
GROUP BY c.cust_id, c.name, c.city;
SELECT *, RANK() OVER (ORDER BY total DESC) AS position FROM sales_report;
SELECT DATE_FORMAT(order_date,'%Y-%m') AS month, SUM(amount) AS sales FROM orders GROUP BY month ORDER BY month;
CREATE USER IF NOT EXISTS 'report_user'@'localhost' IDENTIFIED BY 'ChangeMe@123';
GRANT SELECT ON mysql20.* TO 'report_user'@'localhost';
SHOW GRANTS FOR 'report_user'@'localhost';
