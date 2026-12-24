-- Day 02: Data types and tables
USE mysql20;

DROP TABLE IF EXISTS students;
CREATE TABLE students (id INT, name VARCHAR(50), dob DATE, fees DECIMAL(10,2));
DESCRIBE students;
ALTER TABLE students ADD email VARCHAR(100);
ALTER TABLE students MODIFY name VARCHAR(80);
ALTER TABLE students RENAME COLUMN fees TO course_fee;
ALTER TABLE students DROP COLUMN email;
TRUNCATE TABLE students;
DROP TABLE students;
