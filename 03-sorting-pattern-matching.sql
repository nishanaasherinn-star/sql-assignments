use college_db;
-- Tasks
-- 1. Display all students admitted in 2021 or 2024.
SELECT * FROM students WHERE admission_year IN (2021, 2024);
-- 2. Display all students who are not in the Electronics or Commerce department.
SELECT * FROM students WHERE department NOT IN ('Electronics', 'Commerce');
-- 3. Display first_name, department and percentage of students who scored between 60-- and 70.
SELECT first_name, department, percentage FROM students WHERE percentage BETWEEN 60 AND 70;
-- 4. Display first_name and date_of_birth of students born in the year 2004.
SELECT first_name, date_of_birth FROM students WHERE YEAR(date_of_birth) = 2004;
-- 5. Display all students whose first name starts with the letter A.
SELECT * FROM students WHERE first_name LIKE 'A%';
-- 6. Display all students whose last name ends with "an".
SELECT * FROM students WHERE last_name LIKE '%an';
-- 7. Display all students whose first name contains "th".
SELECT * FROM students WHERE first_name LIKE '%th%';
-- 8. Display all students whose first name has exactly 4 letters.
SELECT * FROM students WHERE first_name LIKE '____';
-- 9. Display all students whose percentage is not yet available.
SELECT * FROM students WHERE percentage IS NULL;
-- 10. Display first_name and city of Computer Science students whose percentage is not yet
-- available.
SELECT first_name, city ,department FROM students WHERE department = 'Computer Science' AND  percentage IS NULL;
-- 11. Display all enrollments where the marks have not been entered yet.
SELECT * FROM enrollments WHERE marks IS NULL;
-- 12. Display first_name and last_name of all students sorted by first name from A to Z.
SELECT first_name, last_name FROM students ORDER BY first_name ASC;
-- 13. Display first_name, department and percentage of all students sorted by department
-- from A to Z, and within each department by percentage from highest to lowest.
SELECT first_name, department, percentage FROM students ORDER BY department ASC, percentage DESC;
-- 14. Display the top 5 students by percentage.
SELECT *
FROM students ORDER BY percentage DESC LIMIT 5;
-- 15. Display first_name and date_of_birth of the 3 youngest students.
SELECT first_name, date_of_birth
FROM students ORDER BY date_of_birth DESC LIMIT 3;
-- 16. Display first_name and percentage of the 3 Commerce students with the lowest
-- percentage, ignoring students whose percentage is not available.
SELECT first_name, percentage FROM students WHERE department = 'Commerce' AND percentage IS NOT NULL ORDER BY percentage ASC LIMIT 3;
