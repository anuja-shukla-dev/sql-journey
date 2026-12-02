USE topper_sql;

-- Q1: Retrieve all records from the students table.
SELECT * FROM students;

-- Q2: Display only the name and email of all students.
SELECT name, email FROM students;

-- Q3: Retrieve details of all female students.
SELECT * FROM students
WHERE gender = 'Female';

-- Q4: Retrieve students whose names end with the letter 'a'.
SELECT * FROM students
WHERE name LIKE '%a';

-- Q5: Find students whose age is greater than 20.
SELECT * 
FROM students
WHERE
age > 20; 

-- Q6: Display all students in descending order of their names.
SELECT * 
FROM students
ORDER BY name DESC;

-- Q7: Retrieve students whose age is between 18 and 20 (inclusive).
SELECT * 
FROM students
WHERE age BETWEEN 18 AND 20;

-- Q8: Retrieve students whose gender is either Female or Other.
SELECT * 
FROM students
WHERE gender = 'Female' OR gender = 'Other';

-- Q9: Count the total number of students in the table.
SELECT COUNT(students.student_id) AS total_students
FROM students;

-- Q10: Find the maximum and minimum age of students.
SELECT MAX(age) AS max_age, MIN(age) AS min_age
FROM students;

-- Q11: Calculate the average age of all students.
SELECT AVG(age) AS average_age
FROM students;

-- Q12: Count the total number of students in each gender group.
SELECT gender, COUNT(*) AS total_students
FROM students
GROUP BY gender;