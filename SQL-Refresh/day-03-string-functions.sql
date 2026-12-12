USE topper_sql;

-- QUESTION 1: Convert student names into uppercase.
SELECT UPPER(name)
FROM students;

-- QUESTION 2: Convert student email addresses into lowercase.
SELECT name, LOWER(email)
FROM students;

-- QUESTION 3: Find the length of each student's name.
SELECT name, LENGTH(name) AS no_of_characters
FROM students;

-- QUESTION 4: Extract the first three characters of each name.
SELECT LEFT(name, 3) 
FROM students;

-- QUESTION 5: Extract the last three characters of each name.
SELECT RIGHT(name, 3)
FROM students;



-- QUESTION 6: Extract the domain name from each student's email address.
SELECT name,
	SUBSTRING_INDEX(email, '@', -1) AS email_domain
FROM students;

-- QUESTION 7: Combine student ID and name into a single column using CONCAT().
SELECT 
	CONCAT(student_id, '-', name) AS student_details
FROM students;

-- QUESTION 8: Extract the first five characters of each email address.
SELECT name,
	SUBSTRING(email, 1, 5) AS email_prefix
FROM students;

-- QUESTION 9: Replace the '@' symbol in email addresses with ' [at] '.
SELECT name,
	REPLACE(email, '@', '[at]')
FROM students;

-- QUESTION 10: Remove leading and trailing spaces from student names using TRIM().
SELECT name, 
	TRIM(name) AS cleaned_name
FROM students;



-- QUESTION 11: Find students whose names contain more than five characters.
SELECT name
FROM students
WHERE LENGTH(name) > 5;

-- QUESTION 12: Display student names in uppercase and sort them alphabetically.
SELECT UPPER(name) AS uppercase_name
FROM students
ORDER BY name ASC;

-- QUESTION 13: Find students whose email addresses contain the word 'gmail'.
SELECT * 
FROM students
WHERE email LIKE '%gmail%';

-- QUESTION 14: Combine student names and email addresses using CONCAT_WS().
SELECT 
CONCAT_WS(' | ', name, email) AS student_details
FROM students;

-- QUESTION 15: Find the student(s) with the longest name using a subquery.
SELECT name, LENGTH(name) AS name_length
FROM students
WHERE LENGTH(name) = (
	SELECT MAX(LENGTH(name))
    FROM students
    );
