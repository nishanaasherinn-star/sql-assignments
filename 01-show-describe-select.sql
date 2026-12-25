-- Show all databases on the server.
SHOW DATABASES;
-- Switch to college_db.
USE college_db;
-- List all tables in college_db.
SHOW TABLES;
-- See the structure of the students, courses and enrollments tables.
DESC students;
DESC courses;
DESC enrollments;
-- Display all columns and all rows from students.
SELECT * FROM students;
-- Display only first_name and last_name from students.
SELECT first_name, last_name
FROM students;
-- Display first_name, date_of_birth, city, department and percentage from students.
SELECT first_name, date_of_birth, city, department, percentage
FROM students;
-- Display all columns from courses.
SELECT * FROM courses;
-- Display course_name and credits from courses. Then display student_id, course_id and marks from enrollments.
SELECT course_name, credits
FROM courses;
-- Display first_name as Name and city as Home_City from students.
SELECT first_name AS Name, city AS Home_City
FROM students;
-- Display course_name as Course and credits as Credit_Points from courses.
SELECT course_name AS Course, credits AS Credit_Points
FROM courses;
-- Display student_id as ID and first_name as First Name from students.
SELECT student_id AS ID, first_name AS `First Name`
FROM students;
