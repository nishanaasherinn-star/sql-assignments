USE COLLEGE_DB;
-- 1. Display the first name and percentage of students whose percentage is above the average percentage.
SELECT first_name, percentage FROM students WHERE percentage > (SELECT AVG(percentage)FROM students);
-- 2. Display the first name and percentage of the student with the highest percentage.
SELECT first_name, percentage FROM students WHERE percentage = (SELECT MAX(percentage)FROM students);
-- 3. Display the first name and department of students who are in the same department as Parvathy.
SELECT first_name, department FROM students WHERE department = ( SELECT department FROM students WHERE first_name = 'Parvathy');
-- 4. Display the enrollment ID and marks of enrollments with marks above the average marks of all enrollments.
SELECT enrollment_id, marks FROM enrollments WHERE marks > ( SELECT AVG(marks) FROM enrollments);
-- 5. Display the course name and credits of courses that have more credits than the average credits.
SELECT course_name, credits FROM courses WHERE credits > ( SELECT AVG(credits)FROM courses);
-- 6. Display the departments whose average percentage is above the average percentage of all students.
SELECT department, AVG(percentage) AS average_percentage FROM students GROUP BY department HAVING AVG(percentage) > (SELECT AVG(percentage)FROM students);
-- 7. Display the first name of students who are not enrolled in any course.
SELECT first_name FROM students WHERE student_id NOT IN (SELECT student_id FROM enrollments);
-- 8. Display the course name of courses in which at least one student scored above 90.
SELECT course_name FROM courses WHERE course_id IN (SELECT course_id FROM enrollments WHERE marks > 90);
-- 9. Display the first name of students who have at least one semester result recorded.
SELECT first_name FROM students WHERE student_id IN (SELECT student_id FROM enrollments WHERE marks IS NOT NULL);
-- 10. Display the first name and percentage of students whose percentage is higher than every Mechanical student's percentage.
--  Ignore students whose percentage is not available.
SELECT first_name, percentage FROM students WHERE percentage IS NOT NULL AND percentage > ALL ( SELECT percentage FROM students WHERE department = 'Mechanical' AND percentage IS NOT NULL);
-- 11. Display the first name and percentage of students whose percentage is higher than at least one Commerce student's percentage.
--  Ignore students whose percentage is not available.
SELECT first_name, percentage FROM students WHERE percentage IS NOT NULL AND percentage > ANY ( SELECT percentage FROM students WHERE department = 'Commerce' AND percentage IS NOT NULL);
-- 12. Display the departments whose average percentage is above the average percentage of all students.
SELECT department, AVG(percentage) AS average_percentage FROM students GROUP BY department HAVING AVG(percentage) > (SELECT AVG(percentage) FROM students);
