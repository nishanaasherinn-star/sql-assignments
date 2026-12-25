use college_db;
-- Tasks
--  Display the first names of all students in capital letters.
SELECT UPPER(first_name) AS first_name FROM students;
-- 2. Display the last names of all students in small letters.
SELECT LOWER(last_name) AS last_name FROM students;
-- 3. Display the full name of every student (first name, a space, then last name) with the heading-- Full Name.
SELECT CONCAT(first_name, ' ', last_name) AS 'Full Name' FROM students;
-- 4. Display each student’s first name along with the number of letters in it.
SELECT first_name, LENGTH(first_name) AS name_length FROM students;
-- 5. Display the first three letters of each student’s first name.
SELECT first_name, LEFT(first_name, 3) AS first_three_letters FROM students;
-- 6. Display each student’s initials, made of the first letter of the first name followed by the first
-- letter of the last name, with the heading Initials.
SELECT CONCAT(LEFT(first_name, 1), LEFT(last_name, 1)) AS Initials FROM students;
-- 7. Display the first names of students whose first name has more than 6 letters.
SELECT first_name FROM students WHERE LENGTH(first_name) > 6;
-- 8. Display a student code for every student, made of the first four letters of the department in
-- capital letters followed by the student ID (for example COMP1), with the heading Student
-- Code.
SELECT CONCAT(UPPER(LEFT(department, 4)), student_id) AS 'Student Code' FROM students;
-- 9. Take the text Route Academy with 3 extra spaces typed before it and 3 extra spaces typed
-- after it. Display the text after removing the extra spaces, and also display its length before
-- and after removing the spaces.
SELECT
    TRIM('   Route Academy   ') AS cleaned_text,
    LENGTH('   Route Academy   ') AS length_before,
    LENGTH(TRIM('   Route Academy   ')) AS length_after;
-- 10. Display each student’s first name along with the year of birth.
SELECT first_name, YEAR(date_of_birth) AS birth_year FROM students;
-- 11. Display each student’s first name along with the month of birth as a number.
SELECT first_name, MONTH(date_of_birth) AS birth_month FROM students;
-- 12. Display the first name and date of birth of students born in March.
SELECT first_name, date_of_birth FROM students WHERE MONTH(date_of_birth) = 3;
-- 13. Display each student’s date of birth in the form 12-03-2004 (day, month, year).
SELECT first_name, DATE_FORMAT(date_of_birth, '%d-%m-%Y') AS formatted_dob FROM students;
-- 14. Display each student’s date of birth in the form 12 March 2004.
SELECT first_name, DATE_FORMAT(date_of_birth, '%d %M %Y') AS formatted_dob FROM students;
-- 15. Display each student’s first name along with the number of days from the date of birth to 1
-- January 2026.
SELECT first_name, DATEDIFF('2026-01-01', date_of_birth) AS total_days FROM students;
-- 16. Display the number of students born in each year.
SELECT YEAR(date_of_birth) AS birth_year, COUNT(*) AS total_students FROM students GROUP BY YEAR(date_of_birth);
-- 17. For students born in 2004, display the departments that have at least 5 such students, along
-- with the number of students.
SELECT department, COUNT(*) AS total_students FROM students WHERE YEAR(date_of_birth) = 2004 GROUP BY department HAVING COUNT(*) >= 5;
