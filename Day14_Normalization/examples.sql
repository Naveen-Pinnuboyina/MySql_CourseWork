-- Day 14: Normalization
USE mysql20;

DROP TABLE IF EXISTS n_item, n_order, n_product, n_customer;
CREATE TABLE n_customer (id INT PRIMARY KEY, name VARCHAR(50), city VARCHAR(50));
CREATE TABLE n_product (id INT PRIMARY KEY, name VARCHAR(50), price DECIMAL(10,2));
CREATE TABLE n_order (id INT PRIMARY KEY, cust_id INT, FOREIGN KEY (cust_id) REFERENCES n_customer(id));
CREATE TABLE n_item (order_id INT, product_id INT, qty INT,
  PRIMARY KEY (order_id, product_id),
  FOREIGN KEY (order_id) REFERENCES n_order(id),
  FOREIGN KEY (product_id) REFERENCES n_product(id));
SHOW TABLES LIKE 'n\_%';
