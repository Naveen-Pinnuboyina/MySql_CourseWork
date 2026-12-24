-- Day 07: String, numeric and date functions
USE mysql20;

-- Q1. First 3 letters of each name in capitals.
SELECT UPPER(LEFT(name,3)) FROM employees;

-- Q2. Completed years of service.
SELECT name, TIMESTAMPDIFF(YEAR, hire_date, CURDATE()) AS years FROM employees;
