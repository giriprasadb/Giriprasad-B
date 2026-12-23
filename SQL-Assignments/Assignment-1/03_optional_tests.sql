-- Optional demonstration. Run after 02_constraints.sql on a fresh assignment database.
USE employee;

INSERT INTO departments (department_id, department_name)
VALUES (1, 'Engineering'), (2, 'Human Resources');

INSERT INTO location (location) VALUES ('Mumbai'), ('Pune');

-- Look up the automatically generated location IDs.
SELECT * FROM location ORDER BY location_id;
SET @mumbai_id = (SELECT location_id FROM location WHERE location = 'Mumbai');
SET @pune_id = (SELECT location_id FROM location WHERE location = 'Pune');

INSERT INTO employees
    (employee_id, employee_name, gender, age, designation, department_id, location_id, salary)
VALUES
    (101, 'Aarav Shah', 'M', 25, 'Developer', 1, @mumbai_id, 60000.00),
    (102, 'Meera Rao', 'F', 28, 'HR Executive', 2, @pune_id, 55000.00);

-- hire_date is omitted above to demonstrate its default.
SELECT e.employee_id, e.employee_name, e.gender, e.age, e.hire_date,
       d.department_name, l.location
FROM employees AS e
LEFT JOIN departments AS d ON e.department_id = d.department_id
LEFT JOIN location AS l ON e.location_id = l.location_id
ORDER BY e.employee_id;

-- Optional rejection tests. Uncomment and run each statement separately.
-- INSERT INTO departments VALUES (3, 'Engineering');
-- INSERT INTO departments VALUES (4, NULL);
-- INSERT INTO location (location) VALUES ('Mumbai');
-- INSERT INTO location (location) VALUES (NULL);
-- INSERT INTO employees (employee_id, employee_name, gender, age) VALUES (103, NULL, 'M', 20);
-- INSERT INTO employees (employee_id, employee_name, gender, age) VALUES (104, 'Test', 'M', 17);
-- INSERT INTO employees (employee_id, employee_name, gender, age, department_id) VALUES (105, 'Test', 'M', 20, 999);
-- INSERT INTO employees (employee_id, employee_name, gender, age, location_id) VALUES (106, 'Test', 'M', 20, 999);
-- INSERT INTO employees (employee_id, employee_name, gender, age) VALUES (107, 'Test', 'X', 20);
-- INSERT INTO employees (employee_id, employee_name, gender, age) VALUES (101, 'Test', 'M', 20);
