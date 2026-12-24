-- Run this first. It resets the sample database.
DROP DATABASE IF EXISTS mysql20;
CREATE DATABASE mysql20;
USE mysql20;
CREATE TABLE departments (dept_id INT PRIMARY KEY, dept_name VARCHAR(40), city VARCHAR(40));
CREATE TABLE employees (emp_id INT PRIMARY KEY, name VARCHAR(40), dept_id INT, salary DECIMAL(10,2), manager_id INT, hire_date DATE,
  FOREIGN KEY (dept_id) REFERENCES departments(dept_id));
CREATE TABLE customers (cust_id INT PRIMARY KEY, name VARCHAR(40), city VARCHAR(40));
CREATE TABLE orders (order_id INT PRIMARY KEY, cust_id INT, amount DECIMAL(10,2), order_date DATE,
  FOREIGN KEY (cust_id) REFERENCES customers(cust_id));
INSERT INTO departments VALUES (1,'IT','Hyderabad'),(2,'HR','Bengaluru'),(3,'Sales','Chennai'),(4,'Legal','Pune');
INSERT INTO employees VALUES
(1,'Asha',1,95000,NULL,'2019-03-10'),(2,'Ravi',1,72000,1,'2021-07-01'),(3,'Kiran',2,48000,1,'2022-02-15'),
(4,'Meena',3,55000,1,'2020-11-20'),(5,'Arjun',3,42000,4,'2023-05-05'),(6,'Divya',1,72000,1,'2022-09-12'),
(7,'Sunil',NULL,39000,4,'2024-01-08');
INSERT INTO customers VALUES (1,'Anil','Hyderabad'),(2,'Bhavya','Vizag'),(3,'Charan','Vijayawada');
INSERT INTO orders VALUES (101,1,2500,'2026-01-15'),(102,1,4000,'2026-02-03'),(103,2,1500,'2026-02-20');
