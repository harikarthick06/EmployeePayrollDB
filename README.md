# Employee Payroll DB

MySQL-based Employee Payroll Service covering UC1 to UC7.

## Use Cases

| UC | Description |
|----|-------------|
| UC1 | Create `payroll_service` database |
| UC2 | Create `employee_payroll` table |
| UC3 | Insert employee payroll data |
| UC4 | Retrieve all employee payroll data |
| UC5 | Retrieve salary by name & filter by date range |
| UC6 | Add `gender` column and update rows |
| UC7 | Aggregate functions (SUM, AVG, MIN, MAX, COUNT) grouped by gender |

## How to Run

```bash
mysql -u root -p < employee_payroll_uc1_to_uc7.sql
```

## Table Schema

```sql
CREATE TABLE employee_payroll (
    id     INT UNSIGNED NOT NULL AUTO_INCREMENT,
    name   VARCHAR(150) NOT NULL,
    gender CHAR(1),
    salary DOUBLE       NOT NULL,
    start  DATE         NOT NULL,
    PRIMARY KEY (id)
);
```

## Sample Data

| id | name    | gender | salary      | start      |
|----|---------|--------|-------------|------------|
| 1  | Bill    | M      | 1,000,000   | 2018-01-03 |
| 2  | Mark    | F      | 2,000,000   | 2019-11-13 |
| 3  | Charlie | M      | 3,000,000   | 2020-05-21 |
