USE topper_db;

-- Create an employee table with a self-referencing foreign key to establish manager relationships.
CREATE TABLE day12_employees (
employee_id INT PRIMARY KEY,
employee_name VARCHAR(50) NOT NULL,
manager_id INT,
FOREIGN KEY (manager_id)
REFERENCES day12_employees(employee_id)
);

-- Insert employee records along with their respective manager IDs.
INSERT INTO day12_employees
(employee_id, employee_name, manager_id)
VALUES
(101, 'Ananya', 103),
(102, 'Rahul', 103),
(103, 'Priya', NULL);
(104, 'Karan', 102);

-- Display all records from the employees table.
SELECT * FROM day12_employees;

-- QUESTION 1
-- Display all employees and their managers, including employees without managers, using LEFT JOIN.
SELECT e.employee_name AS employee, m.employee_name AS manager
FROM day12_employees AS e
LEFT JOIN day12_employees AS m
ON e.manager_id = m.employee_id;

-- QUESTION 2
-- Display only employees who have a manager using INNER JOIN.
SELECT e.employee_name AS employee, m.employee_name AS manager
FROM day12_employees AS e
JOIN day12_employees AS m
ON e.manager_id = m.employee_id;

-- QUESTION 3
-- Find employees who share the same manager without displaying duplicate pairs.
SELECT e.employee_name AS employee, m.manager_id 
FROM day12_employees AS e
JOIN day12_employees AS m
ON e.manager_id = m.manager_id
AND e.employee_id < m.employee_id;

-- QUESTION 4
-- Display two employees sharing the same manager along with their manager's name.
SELECT e1.employee_name AS employee_1, e2.employee_name AS employee_2, m.employee_name AS manager_name
FROM day12_employees AS e1
JOIN day12_employees AS e2
ON e1.manager_id = e2.manager_id
JOIN day12_employees AS m
ON e2.manager_id = m.employee_id
AND e1.employee_id < e2.employee_id;

-- QUESTION 5
-- Find employees whose manager is Priya.
SELECT e.employee_name AS employee, m.employee_name AS manager
FROM day12_employees AS e
JOIN day12_employees AS m
ON e.manager_id = m.employee_id
WHERE m.employee_name = 'Priya';

-- QUESTION 6
-- Find employees whose manager is Rahul.
SELECT e.employee_name AS employee, m.employee_name AS manager
FROM day12_employees AS e
JOIN day12_employees AS m
ON e.manager_id = m.employee_id
WHERE m.employee_name = 'Rahul';

-- QUESTION 7
-- Display employee pairs who share the same manager along with the manager's name.
SELECT e1.employee_name AS employee_1, e2.employee_name AS employee_2, m.employee_name AS manager
FROM day12_employees AS e1
JOIN day12_employees AS e2
ON e1.manager_id = e2.manager_id
JOIN day12_employees AS m
ON e2.manager_id = m.employee_id
WHERE e1.employee_id < e2.employee_id;

-- QUESTION 8
-- Find employees whose manager's name starts with 'P' using the LIKE operator.
SELECT e.employee_name AS employee, m.employee_name AS manager
FROM day12_employees AS e
JOIN day12_employees AS m
ON e.manager_id = m.employee_id
WHERE m.employee_name LIKE 'P%';