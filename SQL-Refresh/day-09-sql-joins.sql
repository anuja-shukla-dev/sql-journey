USE topper_db;

-- QUESTION 1: Retrieve employees with their matching department names using INNER JOIN.
SELECT employee_name, department_name
FROM day08_employees
INNER JOIN day08_departments
ON day08_employees.department_id = day08_departments.department_id;


-- QUESTION 2: Display all employees and their matching department names using LEFT JOIN.
SELECT employee_name, department_name
FROM day08_employees
LEFT JOIN day08_departments
ON day08_employees.department_id = day08_departments.department_id;


-- QUESTION 3: Display all departments and their matching employees using RIGHT JOIN.
SELECT employee_name, department_name
FROM day08_employees
RIGHT JOIN day08_departments
ON day08_employees.department_id = day08_departments.department_id;


-- QUESTION 4: Find departments that do not have any employees.
SELECT d.department_id, d.department_name
FROM day08_employees AS e
RIGHT JOIN day08_departments AS d
ON e.department_id = d.department_id
WHERE e.employee_id IS NULL;


-- Insert three project records associated with existing departments.
INSERT INTO day08_projects
(project_id, project_name, department_id)
VALUES
(201, 'Website Redesign', 1),
(202, 'Recruitment Portal', 2),
(203, 'Budget Analysis', 3);


-- QUESTION 5: Retrieve employee, department, and project details by joining three tables.
SELECT employee_name, department_name, project_name
FROM day08_employees
INNER JOIN day08_departments
ON day08_employees.department_id = day08_departments.department_id
INNER JOIN day08_projects
ON day08_departments.department_id = day08_projects.department_id;


-- QUESTION 6: Retrieve employee, department, and project details using table aliases.
SELECT employee_name, department_name, project_name
FROM day08_employees AS e
INNER JOIN day08_departments AS d
ON e.department_id = d.department_id
INNER JOIN day08_projects AS p
ON d.department_id = p.department_id;


-- QUESTION 7: Display all employees with their department and project details using LEFT JOIN.
SELECT e.employee_name, d.department_name, p.project_name
FROM day08_employees AS e
LEFT JOIN day08_departments AS d
ON e.department_id = d.department_id
LEFT JOIN day08_projects AS p
ON d.department_id = p.department_id;


-- QUESTION 8: Display all departments with their matching project names, including departments without projects.
SELECT d.department_name, p.project_name
FROM day08_departments AS d
LEFT JOIN day08_projects AS p
ON d.department_id = p.department_id;


-- QUESTION 9: Find employees who are not assigned to any department using LEFT JOIN and IS NULL.
SELECT e.employee_id, e.employee_name, d.department_name
FROM day08_employees AS e
LEFT JOIN day08_departments AS d
ON e.department_id = d.department_id
WHERE d.department_id IS NULL;


-- QUESTION 10: Display all employees but match department details only for the IT department.
SELECT e.employee_name, d.department_name
FROM day08_employees AS e
LEFT JOIN day08_departments AS d
ON e.department_id = d.department_id
AND d.department_name = 'IT';
