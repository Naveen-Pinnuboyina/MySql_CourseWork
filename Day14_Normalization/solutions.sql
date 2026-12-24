-- Day 14: Normalization
USE mysql20;

-- Q1. Design a many-to-many link between students and courses.
DROP TABLE IF EXISTS student_course;
CREATE TABLE student_course (student_id INT, course_id INT, PRIMARY KEY (student_id, course_id));
