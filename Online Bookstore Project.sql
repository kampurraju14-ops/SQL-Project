CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    position VARCHAR(100) ,
    department VARCHAR(100) ,
    hire_date DATE ,
    salary NUMERIC(10, 2) 
);
SELECT * from employees;

INSERT INTO employees(name, position, department, hire_date, salary)
		VALUES ('Ajit Sharma', 'Data Analyst', 'Data Science', '2022-05-15', 65000.00),
				('Priya Deasai', 'Software Engineer', 'IT', '2021-09-20', 75000.00),
				('Rajesh Kumar', 'HR Manager', 'Human Resources', '2019-03-10', 82000.00),
				('Sneha Patel', 'Marketing Specialist', 'Marketing', '2020-11-25', 50000.00),
				('Vikram Singh', 'Sales Execution', 'Sales', '2023-02-12', 62000.00);

TRUNCATE TABLE employees RESTART IDENTITY;

CREATE TABLE employees2 (
    employee_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    position VARCHAR(100) ,
    department VARCHAR(100) ,
    hire_date DATE ,
    salary NUMERIC(10, 2) );

SELECT * FROM employees2;

INSERT INTO employees2(employee_id, name, position, department, hire_date, salary)
		VALUES (101, 'Ajit Sharma', 'Data Analyst', 'Data Science', '2022-05-15', 65000.00),
				(102, 'Priya Deasai', 'Software Engineer', 'IT', '2021-09-20', 75000.00),
				(103, 'Rajesh Kumar', 'HR Manager', 'Human Resources', '2019-03-10', 82000.00),
				(104, 'Sneha Patel', 'Marketing Specialist', 'Marketing', '2020-11-25', 50000.00),
				(105, 'Vikram Singh', 'Sales Execution', 'Sales', '2023-02-12', 62000.00);

DELETE FROM employees2
WHERE employee_id=105;

ALTER TABLE employees2
DROP COLUMN salary;

DROP TABLE IF EXISTS employee2;