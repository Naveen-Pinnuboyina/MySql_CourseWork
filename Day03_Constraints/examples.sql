-- Day 03: Constraints
USE mysql20;

DROP TABLE IF EXISTS enroll, course;
CREATE TABLE course (course_id INT AUTO_INCREMENT PRIMARY KEY, title VARCHAR(50) NOT NULL UNIQUE);
CREATE TABLE enroll (
  id INT AUTO_INCREMENT PRIMARY KEY,
  course_id INT NOT NULL,
  age INT CHECK (age >= 18),
  status VARCHAR(20) DEFAULT 'active',
  FOREIGN KEY (course_id) REFERENCES course(course_id) ON DELETE CASCADE
);
INSERT INTO course (title) VALUES ('MySQL'), ('Python');
INSERT INTO enroll (course_id, age) VALUES (1, 21), (2, 25);
DELETE FROM course WHERE course_id = 2;
SELECT * FROM enroll;
