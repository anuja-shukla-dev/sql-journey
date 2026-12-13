USE topper_sql;

-- CREATE TABLE students_day04 AS
-- SELECT * FROM students;

-- SELECT * FROM students_day04;

-- QUESTION 1: Update the age of a student with a specific student ID.
UPDATE students_day04
SET age = 12
WHERE student_id = 5;

-- QUESTION 2: Change the gender of a student using their student ID.
UPDATE students_day04
SET gender = 'Female'
WHERE student_id = 3;

-- QUESTION 3: Update the email address of a specific student.
UPDATE students_day04
SET email = 'arjunmehta07@example.com'
WHERE student_id = 7;

-- QUESTION 4: Increase the age of all students by 1.
UPDATE students_day04
SET age = age + 1;

-- QUESTION 5: Change the name of a student using their student ID.
UPDATE students_day04
SET name = 'Ananya Verma'
WHERE student_id = 2;

-- QUESTION 6: Update the gender of students whose age is below 18.
UPDATE students_day04
SET gender = 'Other'
WHERE age < 18;

-- QUESTION 7: Change the email address of a specific student.
UPDATE students_day04
SET email = 'priya.singh@gmail.com'
WHERE student_id = 4;

-- QUESTION 8: Delete a student using their student ID.
DELETE from students_day04
WHERE student_id = 10;

-- QUESTION 9: Delete all students whose age is below 18.
DELETE FROM students_day04
WHERE age < 18;

-- QUESTION 10: Delete all students belonging to the Other gender category.
DELETE FROM students_day04
WHERE gender = 'Other';

-- QUESTION 11: Increase the age of female students by 2.
UPDATE students_day04
SET age = age + 2
WHERE gender = 'Female';

-- QUESTION 12: Assign an email address to students whose email is NULL.
UPDATE students_day04
SET email = '123@gmail.com'
WHERE email IS NULL;

-- QUESTION 13: Delete students whose names start with the letter A.
DELETE FROM students_day04
WHERE name LIKE 'A%';

-- QUESTION 14: Increase the age of students aged between 18 and 20 by 1.
UPDATE students_day04
SET age = age + 1
WHERE age BETWEEN 18 AND 20;

-- QUESTION 15: Remove all records from the table using TRUNCATE.
-- TRUNCATE TABLE students_day04;
