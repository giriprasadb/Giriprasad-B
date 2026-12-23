-- MySQL Assignment 1 | Part 2: Constraints
-- WARNING: This deletes any existing employee database.
-- Requires MySQL 8.0.16 or later for enforced CHECK constraints.

DROP DATABASE IF EXISTS employee;
CREATE DATABASE employee;
USE employee;

-- Department IDs identify each department. Names must be unique and present.
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);

-- Generate location IDs automatically. Locations must be unique and present.
CREATE TABLE location (
    location_id INT AUTO_INCREMENT PRIMARY KEY,
    location VARCHAR(30) NOT NULL UNIQUE
);

-- Employee identifiers, names, gender, age, date and relationships.
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50) NOT NULL,
    gender ENUM('M', 'F') NOT NULL,
    age INT NOT NULL,
    hire_date DATE NOT NULL DEFAULT (CURRENT_DATE),
    designation VARCHAR(100),
    department_id INT,
    location_id INT,
    salary DECIMAL(10, 2),
    CONSTRAINT chk_employee_gender CHECK (gender IN ('M', 'F')),
    CONSTRAINT chk_employee_age CHECK (age >= 18),
    CONSTRAINT fk_employee_department
        FOREIGN KEY (department_id) REFERENCES departments(department_id),
    CONSTRAINT fk_employee_location
        FOREIGN KEY (location_id) REFERENCES location(location_id)
);

-- Inspect the resulting definitions
SHOW CREATE TABLE departments;
SHOW CREATE TABLE location;
SHOW CREATE TABLE employees;
