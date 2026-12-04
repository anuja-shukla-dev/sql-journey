USE topper_sql;

-- Q1: Retrieve all unique gender values from the students table.
SELECT DISTINCT (gender) FROM students;

-- Q2: Display the first five records from the students table.
SELECT * FROM students
LIMIT 5;

-- Q3: Retrieve the names and ages of the three youngest students.
SELECT name, age
FROM students
ORDER BY age ASC 
LIMIT 3;

-- Q4: Retrieve the names and ages of the five oldest students.
SELECT name, age 
FROM students
ORDER BY age DESC
LIMIT 5;

-- Q5: Display students whose ages are 18, 19, or 20.
SELECT name, age
FROM students
WHERE age in (18, 19, 20);

-- Q6: Retrieve students whose names contain 'a' and whose age is greater than 18.
SELECT * FROM students
WHERE name LIKE '%a%'
AND age > 18;

-- Q7: Retrieve students whose names start with 'a' or end with 'a'.
SELECT name FROM students
WHERE name LIKE '%A' OR name LIKE 'a%';

-- Q8: Display students whose ages are outside the range of 18 to 22.
SELECT * FROM students
WHERE age NOT BETWEEN 18 AND 22;

-- Q9: Count the number of students in each gender group.
SELECT COUNT(gender) 
FROM students
GROUP BY gender;

-- Q10: Display gender groups having more than five students.
SELECT gender, COUNT(gender)
FROM students
GROUP BY gender
HAVING COUNT(gender) > 5;

-- Q11: Calculate the average age of students in each gender group.
SELECT gender, AVG(age) AS average_age
FROM students
GROUP BY gender;

-- Q12: Display gender groups whose average age is greater than 20.
SELECT gender, AVG(age) AS average_age
FROM students
GROUP BY gender
HAVING AVG(age) > 20;

-- Q13: Classify students into age categories using CASE WHEN.
SELECT name, age,
	CASE
		WHEN age < 18 THEN 'Minor'
		WHEN age BETWEEN 18 AND 20 THEN 'Young Adult'
        ELSE 'Adult'
	END AS 'age_category'
FROM students;

-- Q14: Categorize students based on their gender using CASE WHEN.
SELECT name, gender,
CASE
	WHEN gender = 'Female' THEN 'Female Student'
    WHEN gender = 'Male' THEN 'Male Student'
    ELSE 'Other Category'
	END AS 'student_category'
FROM students;

-- Q15: Find the second-highest distinct age using a subquery.
SELECT MAX(age) AS second_highest_age
FROM students
WHERE age < (
	SELECT MAX(age) 
    FROM students
    );
