CREATE DATABASE IF NOT EXISTS SS04_ex05;
USE SS04_ex05;

CREATE TABLE IF NOT EXISTS employees (
    employee_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(200) NOT NULL,
    birth_year INT,
    department VARCHAR(100),
    salary DECIMAL(15, 2),
    phone VARCHAR(20) DEFAULT NULL
);

INSERT INTO employees (full_name, birth_year, department, salary, phone) VALUES
('Nguyễn Hoàng Anh', 1995, 'IT', 15000000, '012345678987'),
('Trương Bá Trình', 1995, 'HR', 150000000, NULL),
('Trần Văn Bình', 1990, 'IT', 25000000, '012345678987'),
('Phạm Tuấn Anh', 1992, 'Marketing', 18000000, '012345678987'),
('Đỗ Thùy Chi', 1996, 'HR', 9000000, NULL),
('Hoàng Văn Dũng', 1993, 'IT', 4500000, '012345678987'),
('Vũ Minh Anh', 1997, 'IT', 11000000, '012345678987'),
('Bùi Tuyết Mai', 1994, 'Sales', 13000000, '012345678987'),
('Ngô Quốc Bảo', 1991, 'HR', 21000000, '012345678987'),
('Lý Thu Thảo', 1999, 'IT', 16000000, NULL);

SELECT * FROM employees
WHERE salary BETWEEN 10000000 AND 20000000;

SELECT * FROM employees 
WHERE department IN ('IT', 'HR');

SELECT * FROM employees 
WHERE full_name LIKE '%Anh%';

SELECT * FROM employees 
WHERE phone IS NULL;

UPDATE employees 
SET salary = salary * 1.1 
WHERE department = 'IT';
SELECT * FROM employees WHERE department = 'IT';

DELETE FROM employees 
WHERE salary < 5000000;
SELECT * FROM employees;
