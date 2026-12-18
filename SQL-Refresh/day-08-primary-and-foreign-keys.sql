USE topper_db;

-- QUESTION 1: Create a departments table with a primary key and NOT NULL constraint.
CREATE TABLE day08_departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL
) ENGINE = InnoDB;


-- QUESTION 2: Create an employees table with a foreign key referencing departments.
CREATE TABLE day08_employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    department_id INT,
    CONSTRAINT fk_employee_department
        FOREIGN KEY (department_id)
        REFERENCES day08_departments(department_id)
) ENGINE = InnoDB;


-- QUESTION 3: Insert three department records into the parent table.
INSERT INTO day08_departments
(department_id, department_name)
VALUES
(1, 'IT'),
(2, 'HR'),
(3, 'Finance');

-- Verify the inserted department records.
SELECT * FROM day08_departments;


-- QUESTION 4: Insert employee records with valid department IDs.
INSERT INTO day08_employees
(employee_id, employee_name, department_id)
VALUES
(101, 'Ananya', 1),
(102, 'Rahul', 2),
(103, 'Priya', 3);

-- Verify the inserted employee records.
SELECT * FROM day08_employees;


-- QUESTION 5: Test the foreign key constraint using a non-existing department ID.
-- Expected result: MySQL rejects the insertion.
INSERT INTO day08_employees
(employee_id, employee_name, department_id)
VALUES
(104, 'Arjun', 999);


-- QUESTION 6: Insert an employee with a NULL foreign key value.
-- Expected result: MySQL accepts the insertion because department_id allows NULL.
INSERT INTO day08_employees
(employee_id, employee_name, department_id)
VALUES
(105, 'Karan', NULL);


-- QUESTION 7: Create a student_courses table with a composite primary key.
CREATE TABLE day08_student_courses (
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    PRIMARY KEY (student_id, course_id)
) ENGINE = InnoDB;

-- Insert a student-course combination.
INSERT INTO day08_student_courses
(student_id, course_id, enrollment_date)
VALUES
(1, 101, '2026-12-19');

-- Verify the inserted enrollment record.
SELECT * FROM day08_student_courses;


-- QUESTION 8: Test the composite primary key using a duplicate combination.
-- Expected result: MySQL rejects the insertion.
INSERT INTO day08_student_courses
(student_id, course_id, enrollment_date)
VALUES
(1, 101, '2026-12-20');


-- QUESTION 9: Insert a new student-course combination.
-- Expected result: MySQL accepts the insertion.
INSERT INTO day08_student_courses
(student_id, course_id, enrollment_date)
VALUES
(1, 102, '2026-12-15');


-- Create a projects table without a foreign key for ALTER TABLE practice.
CREATE TABLE day08_projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(100),
    department_id INT
) ENGINE = InnoDB;


-- QUESTION 10: Add a foreign key constraint to the existing projects table.
ALTER TABLE day08_projects
ADD CONSTRAINT fk_project_department
FOREIGN KEY (department_id)
REFERENCES day08_departments(department_id);

-- Verify the table structure and foreign key definition.
SHOW CREATE TABLE day08_projects;


-- QUESTION 11: Remove the foreign key constraint from the projects table.
-- Use the actual constraint name shown by SHOW CREATE TABLE.
ALTER TABLE day08_projects
DROP FOREIGN KEY fk_project_department;


-- QUESTION 12: Create an employees table with ON DELETE CASCADE and ON UPDATE CASCADE.
CREATE TABLE day08_cascade_employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    department_id INT,
    CONSTRAINT fk_cascade_employee_department
        FOREIGN KEY (department_id)
        REFERENCES day08_departments(department_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
) ENGINE = InnoDB;