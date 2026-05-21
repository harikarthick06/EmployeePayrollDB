-- ============================================================
-- Employee Payroll DB - UC1 to UC7
-- ============================================================

-- ============================================================
-- UC1: Create Payroll Service Database
-- ============================================================

CREATE DATABASE IF NOT EXISTS payroll_service;

SHOW DATABASES;

USE payroll_service;

-- ============================================================
-- UC2: Create Employee Payroll Table
-- ============================================================

CREATE TABLE IF NOT EXISTS employee_payroll (
    id     INT UNSIGNED NOT NULL AUTO_INCREMENT,
    name   VARCHAR(150) NOT NULL,
    salary DOUBLE       NOT NULL,
    start  DATE         NOT NULL,
    PRIMARY KEY (id)
);

DESC employee_payroll;

-- ============================================================
-- UC3: Insert Employee Payroll Data
-- ============================================================

INSERT INTO employee_payroll (name, salary, start)
VALUES
    ('Bill',    1000000.00, '2018-01-03'),
    ('Mark',    2000000.00, '2019-11-13'),
    ('Charlie', 3000000.00, '2020-05-21');

-- ============================================================
-- UC4: Retrieve All Employee Payroll Data
-- ============================================================

SELECT * FROM employee_payroll;

-- ============================================================
-- UC5: Retrieve Salary by Name and Employees Joined in Date Range
-- ============================================================

-- Retrieve salary of a particular employee
SELECT salary
FROM employee_payroll
WHERE name = 'Bill';

-- Retrieve employees who joined between a date range (dynamic)
SELECT *
FROM employee_payroll
WHERE start BETWEEN CAST('2018-01-01' AS DATE) AND DATE(NOW());

-- Retrieve employees who joined between a fixed date range
SELECT *
FROM employee_payroll
WHERE start BETWEEN '2018-01-01' AND '2020-12-31';

-- ============================================================
-- UC6: Add Gender Column and Update Rows
-- ============================================================

-- Add gender column after name
ALTER TABLE employee_payroll
ADD gender CHAR(1) AFTER name;

-- Update gender for male employees
UPDATE employee_payroll
SET gender = 'M'
WHERE name = 'Bill' OR name = 'Charlie';

-- Update gender for female employees
UPDATE employee_payroll
SET gender = 'F'
WHERE name = 'Mark';

-- Verify updated data
SELECT * FROM employee_payroll;

-- ============================================================
-- UC7: Aggregate Functions (SUM, AVG, MIN, MAX, COUNT) by Gender
-- ============================================================

-- Sum of salary by gender
SELECT gender, SUM(salary) AS total_salary
FROM employee_payroll
GROUP BY gender;

-- Average salary by gender
SELECT gender, AVG(salary) AS average_salary
FROM employee_payroll
GROUP BY gender;

-- Minimum salary by gender
SELECT gender, MIN(salary) AS minimum_salary
FROM employee_payroll
GROUP BY gender;

-- Maximum salary by gender
SELECT gender, MAX(salary) AS maximum_salary
FROM employee_payroll
GROUP BY gender;

-- Count of employees by gender
SELECT gender, COUNT(*) AS employee_count
FROM employee_payroll
GROUP BY gender;

-- All aggregate functions in one query
SELECT
    gender,
    SUM(salary)  AS total_salary,
    AVG(salary)  AS average_salary,
    MIN(salary)  AS minimum_salary,
    MAX(salary)  AS maximum_salary,
    COUNT(*)     AS employee_count
FROM employee_payroll
GROUP BY gender;
