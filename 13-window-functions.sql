-- 1. Display each student's first name and percentage along with the average percentage of all students.
SELECT first_name,percentage,AVG(percentage) OVER() AS average_percentage FROM students;
-- 2. Display each student's first name, department and percentage along with the average percentage of their own department.
SELECT first_name,department,percentage,AVG(percentage) OVER(PARTITION BY department) AS department_average FROM students;
-- 3. Number the students from the highest percentage to the lowest. Ignore students whose percentage is not available.
SELECT first_name,percentage,ROW_NUMBER() OVER(ORDER BY percentage DESC) AS row_num FROM students WHERE percentage IS NOT NULL;
-- 4. Display each enrollment ID and marks with two more columns: the rank of the marks and the dense rank of the marks,
--  highest marks first. Ignore enrollments without marks.
SELECT enrollment_id, marks,
    RANK() OVER(ORDER BY marks DESC) AS marks_rank,
    DENSE_RANK() OVER(ORDER BY marks DESC) AS dense_ranks
FROM enrollments WHERE marks IS NOT NULL;
-- 5. Display each student's first name, department and percentage, and rank the students inside their 
-- own department from the highest percentage to the lowest. Ignore students whose percentage is not available.
SELECT first_name, department,percentage,RANK() OVER(PARTITION BY department ORDER BY percentage DESC) AS department_rank
FROM students WHERE percentage IS NOT NULL;
-- 6. Display each student's first name, department and date of birth, and number the students
--  inside each department from the oldest to the youngest.
SELECT first_name, department,date_of_birth, ROW_NUMBER() OVER(
        PARTITION BY department
        ORDER BY date_of_birth ASC
    ) AS student_number FROM students;
-- 7. For student ID 1, display each semester and GPA along with the GPA of the previous semester.
SELECT
    semester,
    gpa,
    LAG(gpa) OVER(ORDER BY semester) AS previous_gpa
FROM semester_results
WHERE student_id = 1;
-- 8. For every student, display the student ID, semester and GPA along with the GPA of the previous semester.
SELECT student_id, semester, gpa, LAG(gpa) OVER(
        PARTITION BY student_id
        ORDER BY semester
    ) AS previous_gpa FROM semester_results;
-- 9. For every student, display the student ID, semester and GPA along with the GPA of the next semester.
SELECT student_id,semester,gpa,
    LEAD(gpa) OVER(PARTITION BY student_id ORDER BY semester) AS next_gpa
FROM semester_results;
