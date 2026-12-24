-- Day 11: UNION and CASE
USE mysql20;

-- Q1. Label orders above 3000 as Big, else Small.
SELECT order_id, IF(amount > 3000, 'Big', 'Small') AS size FROM orders;

-- Q2. One list of all cities.
SELECT city FROM departments UNION SELECT city FROM customers;
