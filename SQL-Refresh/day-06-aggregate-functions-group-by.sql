USE topper_sql;

-- QUESTION 1: Count the total number of students.
SELECT COUNT(*) AS total_students
FROM students;

-- QUESTION 2: Calculate the sum of ages of all students.
SELECT SUM(age) AS total_age
FROM students;

-- QUESTION 3: Calculate the average age of all students, rounded to 2 decimal places.
SELECT ROUND(AVG(age), 2) AS average_age
FROM students;

-- QUESTION 4: Find the oldest and youngest student ages.
SELECT MAX(age) AS oldest_student, MIN(age) AS youngest_student
FROM students;

-- QUESTION 5: Count the number of students in each gender category.
SELECT gender, COUNT(gender) AS no_of_students
FROM students
GROUP BY gender;

-- QUESTION 6: Calculate the total age of students in each gender category.
SELECT gender, SUM(age) AS total_age
FROM students
GROUP BY gender;

-- QUESTION 7: Calculate the average age in each gender category.
SELECT gender, ROUND(AVG(age), 2) AS average_age
FROM students
GROUP BY gender;

-- QUESTION 8: Find the oldest and youngest ages in each gender category.
SELECT gender, MAX(age) AS oldest_student, MIN(age) AS youngest_student
FROM students
GROUP BY gender;

-- QUESTION 9: Display gender categories having more than 2 students.
SELECT gender, COUNT(gender) AS no_of_student
FROM students
GROUP BY gender
HAVING COUNT(gender) > 2;

-- QUESTION 10: Count students older than 18 in each gender category having more than 1 student.
SELECT gender, COUNT(gender) AS student_count
FROM students
WHERE age > 18
GROUP BY gender
HAVING COUNT(gender) > 1;

-- QUESTION 11: Count students in each gender category and sort by count in descending order.
SELECT gender, COUNT(gender) AS student_count
FROM students
GROUP BY gender
ORDER BY COUNT(gender) DESC;

-- QUESTION 12: Calculate the average age of students aged 18 or above in each gender category, keeping groups with at least 2 students, and sort by average age in descending order.
SELECT gender, COUNT(gender) AS student_count, ROUND(AVG(age), 2) AS average_age
FROM students
WHERE age >= 18
GROUP BY gender
HAVING student_count >= 2
ORDER BY average_age DESC;

