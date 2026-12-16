USE topper_db;


-- QUESTION 1: Create a students table using PRIMARY KEY, NOT NULL and UNIQUE constraints.

CREATE TABLE day05_students(
student_id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(50) NOT NULL,
email VARCHAR(100) UNIQUE,
age INT
);


-- QUESTION 2: Create a departments table with PRIMARY KEY and NOT NULL constraints.

CREATE TABLE departments(
department_id INT PRIMARY KEY, 
department_name VARCHAR(50) NOT NULL
);


-- QUESTION 3: Create an employees table using PRIMARY KEY, DEFAULT and CHECK constraints.

CREATE TABLE day05_employees(
employee_id INT PRIMARY KEY,
salary DECIMAL(10, 2) DEFAULT 15000,
age INT CHECK (age >= 18)
);


-- QUESTION 4: Insert two students with the same email to test the UNIQUE constraint.

INSERT INTO day05_students
(name, email, age)
VALUES 
('Rohit Shukla', 'rohitshukla01@example.com', 20),
('Rohan Bajpai', 'rohitshukla01@example.com', 21);


-- QUESTION 5: Create an employees table with a FOREIGN KEY referencing departments.

CREATE TABLE day05_employees_fk(
employee_id INT PRIMARY KEY,
employee_name VARCHAR(50) NOT NULL,
department_id INT NOT NULL,
FOREIGN KEY (department_id)
REFERENCES departments(department_id)
);


-- QUESTION 6: Test the FOREIGN KEY constraint using invalid and valid department IDs.

INSERT INTO departments
(department_id, department_name)
VALUES
(1, 'IT');

-- Invalid department ID (999) - expected to fail.

INSERT INTO day05_employees_fk
(employee_id, employee_name, department_id)
VALUES
(101, 'Aarav', 999);

-- Valid department ID (1) - expected to succeed.

INSERT INTO day05_employees_fk
(employee_id, employee_name, department_id)
VALUES
(101, 'Aarav', 1);

SELECT * FROM day05_employees_fk;


-- QUESTION 7: Insert an employee without specifying salary to test the DEFAULT constraint.

INSERT INTO day05_employees
(employee_id, age)
VALUES
(123, 25);

SELECT * FROM day05_employees;


-- QUESTION 8: Add a UNIQUE constraint to the existing age column.

ALTER TABLE day05_students
ADD CONSTRAINT unique_age UNIQUE (age);


-- QUESTION 9: Add a CHECK constraint to ensure student age is at least 18.

ALTER TABLE day05_students
ADD CONSTRAINT age_above_18 CHECK (age >= 18);


-- QUESTION 10: Create a table using a COMPOSITE PRIMARY KEY.

CREATE TABLE student_courses(
student_id INT,
course_id INT,
enrollment_date DATE,
PRIMARY KEY(student_id, course_id)
);


-- QUESTION 11: Create a table with NOT NULL and UNIQUE constraints on email.

CREATE TABLE day05_users(
user_id INT PRIMARY KEY,
username VARCHAR(50) NOT NULL,
email VARCHAR(100) NOT NULL UNIQUE
);


-- QUESTION 12: Remove the UNIQUE constraint from the age column.

ALTER TABLE day05_students
DROP INDEX unique_age;


-- QUESTION 13: Display the structure of the students table.

DESCRIBE day05_students;


-- QUESTION 14: Create two related tables using PRIMARY KEY and FOREIGN KEY,
-- then insert valid records into both tables.

CREATE TABLE day05_courses(
course_id INT PRIMARY KEY,
course_name VARCHAR(50) NOT NULL
);

CREATE TABLE day05_enrollments(
enrollment_id INT PRIMARY KEY,
student_id INT,
course_id INT,
FOREIGN KEY (course_id)
REFERENCES day05_courses(course_id)
);

INSERT INTO day05_courses
(course_id, course_name)
VALUES
(101, 'SQL'),
(102, 'DSA');

INSERT INTO day05_enrollments
(enrollment_id, student_id, course_id)
VALUES
(201, 123, 101);

SELECT * FROM day05_courses;
SELECT * FROM day05_enrollments;
