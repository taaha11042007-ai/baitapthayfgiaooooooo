CREATE DATABASE company_db;
USE company_db;


-- Tạo bảng phòng ban
CREATE TABLE departments(
   department_id INT PRIMARY KEY,
   department_name VARCHAR(50)
);


-- Tạo bảng nhân viên
CREATE TABLE employees(
   employee_id INT PRIMARY KEY,
   full_name VARCHAR(100),
   gender VARCHAR(10),
   salary DECIMAL(10,2),
   hire_date DATE,
   department_id INT,
   FOREIGN KEY(department_id)
   REFERENCES departments(department_id)
);


-- Thêm dữ liệu phòng ban
INSERT INTO departments VALUES
(1,'IT'),
(2,'HR'),
(3,'Marketing'),
(4,'Finance');


-- Thêm dữ liệu nhân viên
INSERT INTO employees VALUES
(1,'Nguyen Van An','Male',15000000,'2024-03-15',1),
(2,'Tran Thi Binh','Female',12000000,'2023-08-10',2),
(3,'Le Van Cuong','Male',18000000,'2025-01-20',1),
(4,'Pham Thi Dung','Female',14000000,'2022-11-01',3),
(5,'Hoang Van Em','Male',10000000,'2024-06-15',1),
(6,'Nguyen Thi Giang','Female',16000000,'2025-03-10',2),
(7,'Do Van Hung','Male',9000000,'2024-01-10',4),
(8,'Le Thi Hoa','Female',22000000,'2023-12-01',3),
(9,'Tran Van Khoa','Male',17000000,'2025-04-20',1),
(10,'Pham Thi Lan','Female',11000000,'2024-08-15',2);



-- Câu 1: Hiển thị thông tin nhân viên
SELECT 
    employee_id AS "Employee ID",
    full_name AS "Employee Name",
    salary AS "Monthly Salary"
FROM employees;


-- Câu 2: Tính lương năm
SELECT
    full_name,
    salary * 12 AS "Annual Salary"
FROM employees;


-- Câu 3: Alias tên và ngày vào làm
SELECT
    full_name AS Name,
    hire_date AS "Start Date"
FROM employees;


-- Câu 4: Đếm nhân viên
SELECT COUNT(*) AS total_employee
FROM employees;


-- Câu 5: Tổng quỹ lương
SELECT SUM(salary) AS total_salary
FROM employees;


-- Câu 6: Lương trung bình
SELECT AVG(salary) AS avg_salary
FROM employees;


-- Câu 7: Lương cao nhất
SELECT MAX(salary) AS max_salary
FROM employees;


-- Câu 8: Lương thấp nhất
SELECT MIN(salary) AS min_salary
FROM employees;


-- Câu 9: Thống kê tổng quan
SELECT
    COUNT(*) AS total_employee,
    SUM(salary) AS total_salary,
    AVG(salary) AS avg_salary,
    MAX(salary) AS max_salary,
    MIN(salary) AS min_salary
FROM employees;


-- Câu 10: Đếm nhân viên từng phòng
SELECT
    department_id,
    COUNT(*) AS total_employee
FROM employees
GROUP BY department_id;


-- Câu 11: Tổng lương từng phòng
SELECT
    department_id,
    SUM(salary) AS total_salary
FROM employees
GROUP BY department_id;


-- Câu 12: Lương trung bình từng phòng
SELECT
    department_id,
    AVG(salary) AS avg_salary
FROM employees
GROUP BY department_id;


-- Câu 13: Lương cao nhất từng phòng
SELECT
    department_id,
    MAX(salary) AS max_salary
FROM employees
GROUP BY department_id;


-- Câu 14: Lương thấp nhất từng phòng
SELECT
    department_id,
    MIN(salary) AS min_salary
FROM employees
GROUP BY department_id;


-- Câu 15: Phòng có từ 3 nhân viên
SELECT
    department_id,
    COUNT(*) AS total_employee
FROM employees
GROUP BY department_id
HAVING COUNT(*) >= 3;


-- Câu 16: Phòng tổng lương > 35 triệu
SELECT
    department_id,
    SUM(salary) AS total_salary
FROM employees
GROUP BY department_id
HAVING SUM(salary) > 35000000;


-- Câu 17: Phòng lương trung bình > 14 triệu
SELECT
    department_id,
    AVG(salary) AS avg_salary
FROM employees
GROUP BY department_id
HAVING AVG(salary) > 14000000;


-- Câu 18: Phòng nhiều hơn 2 người và lương >30 triệu
SELECT
    department_id,
    COUNT(*) AS total_employee,
    SUM(salary) AS total_salary
FROM employees
GROUP BY department_id
HAVING COUNT(*) > 2
AND SUM(salary) > 30000000;


-- Câu 19: Nhân viên lương cao nhất
SELECT *
FROM employees
WHERE salary = (
    SELECT MAX(salary)
    FROM employees
);


-- Câu 20: Nhân viên lương thấp nhất
SELECT *
FROM employees
WHERE salary = (
    SELECT MIN(salary)
    FROM employees
);


-- Câu 21: Lương lớn hơn trung bình
SELECT *
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
);


-- Câu 22: Lương nhỏ hơn trung bình
SELECT *
FROM employees
WHERE salary < (
    SELECT AVG(salary)
    FROM employees
);


-- Câu 23: Cùng phòng với Nguyen Van An
SELECT *
FROM employees
WHERE department_id = (
    SELECT department_id
    FROM employees
    WHERE full_name='Nguyen Van An'
);


-- Câu 24: Lương bằng max
SELECT *
FROM employees
WHERE salary = (
    SELECT MAX(salary)
    FROM employees
);


-- Câu 25: Nhân viên + phòng ban
SELECT
    e.full_name,
    d.department_name
FROM employees e
JOIN departments d
ON e.department_id=d.department_id;


-- Câu 26: Tên giới tính phòng ban
SELECT
    e.full_name,
    e.gender,
    d.department_name
FROM employees e
JOIN departments d
ON e.department_id=d.department_id;


-- Câu 27: Nhân viên sắp xếp lương giảm
SELECT
    e.full_name,
    e.salary,
    d.department_name
FROM employees e
JOIN departments d
ON e.department_id=d.department_id
ORDER BY salary DESC;


-- Câu 28: Đếm theo tên phòng
SELECT
    d.department_name,
    COUNT(e.employee_id) AS total_employee
FROM departments d
LEFT JOIN employees e
ON d.department_id=e.department_id
GROUP BY d.department_name;


-- Câu 29: Nhân viên lương cao nhất từng phòng
SELECT
    e.full_name,
    d.department_name,
    e.salary
FROM employees e
JOIN departments d
ON e.department_id=d.department_id
WHERE salary IN (
    SELECT MAX(salary)
    FROM employees
    GROUP BY department_id
);


-- Câu 30: Phòng có lương trung bình cao hơn công ty
SELECT
    d.department_name,
    AVG(e.salary) AS avg_salary
FROM departments d
JOIN employees e
ON d.department_id=e.department_id
GROUP BY d.department_name
HAVING AVG(e.salary) > (
    SELECT AVG(salary)
    FROM employees
);