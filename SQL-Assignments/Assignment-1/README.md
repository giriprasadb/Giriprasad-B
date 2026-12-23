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

## How to Run

1. Open MySQL Workbench.
2. Connect to a disposable MySQL 8.0.16+ instance.
3. Run the SQL files in order.

**Warning:** Scripts 1 and 2 can delete the `employee` database. Back up any existing data first.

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
