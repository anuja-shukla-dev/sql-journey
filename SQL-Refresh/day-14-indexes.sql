USE topper_db;

-- QUESTION 1
-- Create an index on the manager_id column and display all indexes of the table.
CREATE INDEX idx_manager_id
ON day12_employees(manager_id);

SHOW INDEX FROM day12_employees;

-- QUESTION 2
-- Create a composite index on employee_name and manager_id columns.
CREATE INDEX idx_employee_name_manager
ON day12_employees(employee_name, manager_id);

SHOW INDEX FROM day12_employees;

-- QUESTION 3
-- Use EXPLAIN to examine the query execution plan and check index usage.
EXPLAIN
SELECT * 
FROM day12_employees
WHERE manager_id = 103;

-- QUESTION 4
-- Remove the composite index from the employees table using DROP INDEX.
DROP INDEX idx_employee_name_manager ON day12_employees;

-- QUESTION 5
-- Display all remaining indexes on the employees table.
SHOW INDEX FROM day12_employees;

-- QUESTION 6
-- Create a UNIQUE INDEX on the employee_name column to prevent duplicate names.
CREATE UNIQUE INDEX idx_unique_employee_name
ON day12_employees(employee_name);

SHOW INDEX FROM day12_employees;