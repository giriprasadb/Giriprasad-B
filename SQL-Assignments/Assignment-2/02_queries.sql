-- MySQL Assignment 2 | Querying Data
-- Run after importing 01_insert_data.sql into the Assignment 1 constraint schema.
USE employee;

-- 1. DISTINCT: List unique salaries.
SELECT DISTINCT salary
FROM employees
ORDER BY salary;

-- 2. Aliases: Rename the age and salary columns in the result.
SELECT age AS Employee_Age, salary AS Employee_Salary
FROM employees;

-- 3. WHERE and AND: Salary above 50000 and hired before 2016.
SELECT *
FROM employees
WHERE salary > 50000 AND hire_date < '2016-01-01';

-- 4. Find missing designations and fill them with Data Scientist.
SELECT employee_id, employee_name, designation
FROM employees
WHERE designation IS NULL;

UPDATE employees
SET designation = 'Data Scientist'
WHERE designation IS NULL;

-- 5. ORDER BY: Department ascending, then salary descending.
SELECT *
FROM employees
ORDER BY department_id ASC, salary DESC, employee_id ASC;

-- 6. LIMIT: First five employees hired in 2018, ordered by hire date.
SELECT *
FROM employees
WHERE hire_date >= '2018-01-01' AND hire_date < '2019-01-01'
ORDER BY hire_date ASC, employee_id ASC
LIMIT 5;

-- 7. SUM: Total salary in Finance.
SELECT SUM(e.salary) AS total_finance_salary
FROM employees AS e
JOIN departments AS d ON e.department_id = d.department_id
WHERE d.department_name = 'Finance';

-- 8. MIN: Youngest employee age.
SELECT MIN(age) AS minimum_age
FROM employees;

-- 9. GROUP BY and MAX: Maximum salary per location.
SELECT l.location, MAX(e.salary) AS maximum_salary
FROM location AS l
LEFT JOIN employees AS e ON e.location_id = l.location_id
GROUP BY l.location_id, l.location
ORDER BY l.location;

-- 10. GROUP BY and AVG: Average salary per Analyst designation.
SELECT designation, AVG(salary) AS average_salary
FROM employees
WHERE designation LIKE '%Analyst%'
GROUP BY designation
ORDER BY designation;

-- 11. HAVING: Departments with fewer than three employees, including zero.
SELECT d.department_id, d.department_name, COUNT(e.employee_id) AS employee_count
FROM departments AS d
LEFT JOIN employees AS e ON e.department_id = d.department_id
GROUP BY d.department_id, d.department_name
HAVING COUNT(e.employee_id) < 3
ORDER BY d.department_id;

-- 12. HAVING: Locations where the average age of female employees is below 30.
SELECT l.location, AVG(e.age) AS average_female_age
FROM location AS l
JOIN employees AS e ON e.location_id = l.location_id
WHERE e.gender = 'F'
GROUP BY l.location_id, l.location
HAVING AVG(e.age) < 30
ORDER BY l.location;

-- 13. INNER JOIN: Employees assigned to a department.
SELECT e.employee_name, e.designation, d.department_name
FROM employees AS e
INNER JOIN departments AS d ON e.department_id = d.department_id
ORDER BY e.employee_id;

-- 14. LEFT JOIN: All departments, including those with no employees.
SELECT d.department_name, COUNT(e.employee_id) AS employee_count
FROM departments AS d
LEFT JOIN employees AS e ON e.department_id = d.department_id
GROUP BY d.department_id, d.department_name
ORDER BY d.department_id;

-- 15. RIGHT JOIN: All locations, including those with no employees.
SELECT l.location, e.employee_name
FROM employees AS e
RIGHT JOIN location AS l ON e.location_id = l.location_id
ORDER BY l.location, e.employee_name;
