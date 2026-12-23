-- MySQL Assignment 1 | Part 1: DDL commands
-- Run on a disposable MySQL instance. This script drops the employee database.
-- If employee already exists, CREATE DATABASE will fail. Use a fresh instance
-- or review and back up the existing database before running.

-- 1. Create the database and tables
CREATE DATABASE employee;
USE employee;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);

CREATE TABLE location (
    location_id INT PRIMARY KEY,
    location VARCHAR(30)
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    gender ENUM('M', 'F'),
    age INT,
    hire_date DATE,
    designation VARCHAR(100),
    department_id INT,
    location_id INT,
    salary DECIMAL(10, 2),
    FOREIGN KEY (department_id) REFERENCES departments(department_id),
    FOREIGN KEY (location_id) REFERENCES location(location_id)
);

-- 2. Alter the employees table
ALTER TABLE employees ADD COLUMN email VARCHAR(255);
ALTER TABLE employees MODIFY COLUMN designation VARCHAR(200);
ALTER TABLE employees DROP COLUMN age;
ALTER TABLE employees RENAME COLUMN hire_date TO date_of_joining;

-- 3. Rename tables
RENAME TABLE departments TO Departments_Info, location TO Locations;

-- 4. Remove all employee rows while retaining the table
TRUNCATE TABLE employees;

-- 5. Drop the employees table and the database
DROP TABLE employees;
DROP DATABASE employee;
