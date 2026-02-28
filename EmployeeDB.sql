create database AdvancedEmployeeDB;
show databases;
CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL,
    manager_id INT
);
CREATE TABLE Role1 (
    role_id INT PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL,
    min_salary DECIMAL(10,2),
    max_salary DECIMAL(10,2)
);

CREATE TABLE Employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50) NOT NULL,
    dept_id INT,
    role_id INT,
    salary DECIMAL(10,2),
    hire_date DATE,
    email VARCHAR(50),
    phone VARCHAR(15),
    FOREIGN KEY (dept_id) REFERENCES Department(dept_id),
    FOREIGN KEY (role_id) REFERENCES Role(role_id)
);

CREATE TABLE Attendance (
    attendance_id INT PRIMARY KEY,
    emp_id INT,
    attendance_date DATE,
    status ENUM('Present','Absent','Leave'),
    FOREIGN KEY (emp_id) REFERENCES Employee(emp_id)
);

CREATE TABLE LeaveRequest (
    leave_id INT PRIMARY KEY,
    emp_id INT,
    start_date DATE,
    end_date DATE,
    status ENUM('Approved','Pending','Rejected'),
    FOREIGN KEY (emp_id) REFERENCES Employee(emp_id)
);

CREATE TABLE Project (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(50),
    start_date DATE,
    end_date DATE
);

CREATE TABLE EmployeeProject (
    emp_id INT,
    project_id INT,
    role_in_project VARCHAR(50),
    PRIMARY KEY(emp_id, project_id),
    FOREIGN KEY(emp_id) REFERENCES Employee(emp_id),
    FOREIGN KEY(project_id) REFERENCES Project(project_id)
);

INSERT INTO Department VALUES
(1, 'HR', NULL),
(2, 'IT', NULL),
(3, 'Finance', NULL),
(4, 'Marketing', NULL);

INSERT INTO Role VALUES
(1, 'Manager', 60000, 100000),
(2, 'Senior Developer', 50000, 90000),
(3, 'Junior Developer', 30000, 60000),
(4, 'Analyst', 35000, 65000);

INSERT INTO Employee VALUES
(101, 'Chitra', 1, 1, 90000, '2022-06-01', 'chitra@example.com','9876543210'),
(102, 'Rahul', 2, 2, 80000, '2022-07-01', 'rahul@example.com','9876543211'),
(103, 'Sneha', 3, 4, 55000, '2023-01-15', 'sneha@example.com','9876543212'),
(104, 'Aditya', 2, 3, 50000, '2023-03-20', 'aditya@example.com','9876543213'),
(105, 'Priya', 4, 4, 48000, '2023-05-10', 'priya@example.com','9876543214');

SELECT e.emp_name, d.dept_name, r.role_name, e.salary
FROM Employee e
JOIN Department d ON e.dept_id = d.dept_id
JOIN Role r ON e.role_id = r.role_id;

SELECT d.dept_name, AVG(e.salary) AS avg_salary
FROM Employee e
JOIN Department d ON e.dept_id = d.dept_id
GROUP BY d.dept_name;

SELECT e.emp_name, l.start_date, l.end_date, l.status
FROM LeaveRequest l
JOIN Employee e ON l.emp_id = e.emp_id
WHERE CURDATE() BETWEEN l.start_date AND l.end_date;

SELECT e.emp_name, COUNT(a.attendance_id) AS present_days
FROM Attendance a
JOIN Employee e ON a.emp_id = e.emp_id
WHERE a.status='Present'
GROUP BY e.emp_name;

SELECT p.project_name, e.emp_name, ep.role_in_project
FROM EmployeeProject ep
JOIN Employee e ON ep.emp_id = e.emp_id
JOIN Project p ON ep.project_id = p.project_id;

SELECT emp_name, salary
FROM Employee e
WHERE salary > (SELECT AVG(salary) FROM Employee WHERE role_id=e.role_id);


SELECT d.dept_name, COUNT(e.emp_id) AS total_employees
FROM Employee e
JOIN Department d ON e.dept_id = d.dept_id
GROUP BY d.dept_name;

SELECT d.dept_name, e.emp_name, e.salary
FROM Employee e
JOIN Department d ON e.dept_id = d.dept_id
WHERE (e.dept_id, e.salary) IN (
    SELECT dept_id, MAX(salary)
    FROM Employee
    GROUP BY dept_id
);

SELECT e.emp_name, COUNT(ep.project_id) AS total_projects
FROM EmployeeProject ep
JOIN Employee e ON ep.emp_id = e.emp_id
GROUP BY e.emp_name
HAVING COUNT(ep.project_id) > 1;

SELECT d.dept_name, SUM(e.salary) AS total_salary
FROM Employee e
JOIN Department d ON e.dept_id = d.dept_id
GROUP BY d.dept_name;

SELECT 
    e.emp_name, l.start_date, l.end_date, l.status
FROM
    LeaveRequest l
        JOIN
    Employee e ON l.emp_id = e.emp_id
WHERE
    l.status = 'Pending';

SELECT emp_name, hire_date
FROM Employee
WHERE hire_date >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH);