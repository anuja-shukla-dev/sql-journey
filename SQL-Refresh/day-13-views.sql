USE topper_db;

-- QUESTION 1
-- Create a View displaying employee ID, employee name, and manager ID, then retrieve all records.
CREATE VIEW day13_employee_view AS
SELECT employee_id, employee_name, manager_id
FROM day12_employees;

SELECT * FROM day13_employee_view;

-- QUESTION 2
-- Retrieve employees whose manager ID is 103 from the existing View.
SELECT employee_id, employee_name, manager_id
FROM day13_employee_view
WHERE manager_id = 103;

-- QUESTION 3
-- Create a View using SELF JOIN to display employee names along with their manager names.
CREATE VIEW day13_employee_manager_view AS
SELECT e.employee_name AS employee, m.employee_name AS manager
FROM day12_employees AS e
JOIN day12_employees AS m
ON e.manager_id = m.employee_id;

SELECT * FROM day13_employee_manager_view;

-- QUESTION 4
-- Modify the existing View to display only employee ID and employee name using CREATE OR REPLACE VIEW.
CREATE OR REPLACE VIEW  day13_employee_view AS
SELECT employee_id, employee_name
FROM day12_employees;

SELECT * FROM day13_employee_view;

-- QUESTION 5
-- Delete the employee-manager View using DROP VIEW.
DROP VIEW day13_employee_manager_view;

-- QUESTION 6
-- Delete a View only if it exists using DROP VIEW IF EXISTS.
DROP VIEW IF EXISTS day13_employee_view;