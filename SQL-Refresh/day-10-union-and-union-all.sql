USE topper_db;

-- Create the first table to store student IDs and names.
CREATE TABLE day_10_students_a(
    student_id INT,
    student_name VARCHAR(50)
);

-- Create the second table to store student IDs and names.
CREATE TABLE day_10_students_b(
    student_id INT,
    student_name VARCHAR(50)
);

-- Insert three student records into the first table.
INSERT INTO day_10_students_a
VALUES
(1, 'Ananya'),
(2, 'Rahul'),
(3, 'Priya');

-- Insert three student records into the second table.
INSERT INTO day_10_students_b
VALUES
(3, 'Priya'),
(4, 'Karan'),
(5, 'Riya');


-- QUESTION 1: Combine records from both tables using UNION and remove duplicate rows.
SELECT student_id, student_name
FROM day_10_students_a

UNION

SELECT student_id, student_name
FROM day_10_students_b;


-- QUESTION 2: Combine records from both tables using UNION ALL while keeping duplicate rows.
SELECT student_id, student_name
FROM day_10_students_a

UNION ALL

SELECT student_id, student_name
FROM day_10_students_b;


-- QUESTION 3: Combine filtered records from both tables using UNION.
SELECT student_id, student_name
FROM day_10_students_a
WHERE student_id < 3

UNION

SELECT student_id, student_name
FROM day_10_students_b
WHERE student_id > 3;


-- QUESTION 4: Combine all records from both tables and sort them by student_id in descending order.
SELECT student_id, student_name
FROM day_10_students_a

UNION ALL

SELECT student_id, student_name
FROM day_10_students_b

ORDER BY student_id DESC;


-- QUESTION 5: Combine records using UNION and assign aliases to the output columns.
SELECT student_id AS id, student_name AS full_name
FROM day_10_students_a

UNION

SELECT student_id, student_name
FROM day_10_students_b;


-- QUESTION 6: Combine records using UNION ALL, assign column aliases, and sort by student name in ascending order.
SELECT student_id AS id, student_name AS full_name
FROM day_10_students_a

UNION ALL

SELECT student_id, student_name
FROM day_10_students_b

ORDER BY full_name ASC;


-- QUESTION 7: Combine unique records using UNION, assign column aliases, and sort by student ID in descending order.
SELECT student_id AS id, student_name AS full_name
FROM day_10_students_a

UNION

SELECT student_id, student_name
FROM day_10_students_b

ORDER BY id DESC;
