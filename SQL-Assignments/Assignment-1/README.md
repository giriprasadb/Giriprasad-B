# MySQL Assignment 1 – DDL Commands & Constraints

## Objective
Practice MySQL DDL commands and constraints using an Employee Database.

## Database Schema

### Departments
- department_id – Primary Key
- department_name – Unique, Not Null

### Location
- location_id – Primary Key, Auto Increment
- location – Unique, Not Null

### Employees
- employee_id – Primary Key
- employee_name – Not Null
- gender – M or F
- age – Minimum 18
- hire_date – Current Date by Default
- designation
- department_id – Foreign Key
- location_id – Foreign Key
- salary

## Assignment Files

| File | Description |
|------|-------------|
| 01_ddl_commands.sql | CREATE, ALTER, RENAME, TRUNCATE and DROP |
| 02_constraints.sql | Database creation with constraints |
| 03_optional_tests.sql | Sample data and constraint tests |

## Concepts Covered

- CREATE DATABASE
- CREATE TABLE
- ALTER TABLE
- RENAME TABLE
- TRUNCATE TABLE
- DROP TABLE
- DROP DATABASE
- PRIMARY KEY
- FOREIGN KEY
- UNIQUE
- NOT NULL
- AUTO_INCREMENT
- CHECK
- DEFAULT
