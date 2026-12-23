USE topper_db;

-- QUESTION 1
-- Combine employee and project details with department names using INNER JOIN and UNION ALL.
SELECT e.employee_name AS name, d.department_name AS department
FROM day08_employees AS e
INNER JOIN day08_departments AS d
ON e.department_id = d.department_id

UNION ALL

SELECT p.project_name, d.department_name
FROM day08_projects AS p
INNER JOIN day08_departments AS d
ON p.department_id = d.department_id;

-- QUESTION 2
-- Combine employee and project details using UNION and sort the final result by department.
SELECT e.employee_name AS name, d.department_name AS department
FROM day08_employees AS e
INNER JOIN day08_departments AS d
ON e.department_id = d.department_id

UNION

SELECT p.project_name, d.department_name
FROM day08_projects AS p
INNER JOIN day08_departments AS d
ON p.department_id = d.department_id

ORDER BY department ASC;

-- QUESTION 3
-- Retrieve IT employees and Finance projects using INNER JOIN and combine them with UNION ALL.
SELECT e.employee_name AS name, d.department_name AS department
FROM day08_employees AS e
INNER JOIN day08_departments AS d
ON e.department_id = d.department_id
WHERE d.department_name= 'IT'

UNION ALL

SELECT p.project_name, d.department_name
FROM day08_projects AS p
INNER JOIN day08_departments AS d
ON p.department_id = d.department_id
WHERE d.department_name = 'Finance';

-- QUESTION 4
-- Retrieve all employees and matching projects with department names using LEFT JOIN and INNER JOIN, then combine using UNION.
SELECT e.employee_name AS name, d.department_name AS department
FROM day08_employees AS e
LEFT JOIN day08_departments AS d
ON e.department_id = d.department_id
UNION 

SELECT p.project_name, d.department_name
FROM day08_projects AS p
INNER JOIN day08_departments AS d
ON p.department_id = d.department_id;

-- QUESTION 5
-- Retrieve employees and projects with department names using LEFT JOIN and combine the results using UNION ALL.
SELECT e.employee_name AS name, d.department_name AS department
FROM day08_employees AS e
LEFT JOIN day08_departments AS d
ON e.department_id = d.department_id

UNION ALL

SELECT p.project_name, d.department_name
FROM day08_projects AS p
LEFT JOIN day08_departments AS d
ON p.department_id = d.department_id;

-- QUESTION 6
-- Retrieve HR and Finance employees along with IT projects using UNION ALL and sort by name.
SELECT e.employee_name AS name, d.department_name AS department
FROM day08_employees AS e
INNER JOIN day08_departments AS d
ON e.department_id = d.department_id
WHERE d.department_name IN ('HR', 'Finance')

UNION ALL

SELECT p.project_name, d.department_name
FROM day08_projects AS p
INNER JOIN day08_departments AS d
ON p.department_id = d.department_id
WHERE d.department_name = 'IT'

ORDER BY name ASC;

-- QUESTION 7
-- Combine all employees and matching projects using LEFT JOIN and INNER JOIN, then sort by department in descending order.
SELECT e.employee_name AS name, d.department_name AS department
FROM day08_employees AS e
LEFT JOIN day08_departments AS d
ON e.department_id = d.department_id

UNION 

SELECT p.project_name, d.department_name
FROM day08_projects AS p
INNER JOIN day08_departments AS d
ON p.department_id = d.department_id

ORDER BY department DESC;
