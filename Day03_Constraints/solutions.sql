-- Day 03: Constraints
USE mysql20;

-- Q1. Create users with a unique, required email.
DROP TABLE IF EXISTS users;
CREATE TABLE users (id INT PRIMARY KEY, email VARCHAR(100) NOT NULL UNIQUE);

-- Q2. Add a balance column that cannot be negative.
ALTER TABLE users ADD balance INT DEFAULT 0 CHECK (balance >= 0);
