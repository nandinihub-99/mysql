CREATE DATABASE IF NOT EXISTS join_practice;

USE join_practice;

DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50),
    location VARCHAR(50)
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    department_id INT,
    salary DECIMAL(10,2),
    manager_id INT,

    FOREIGN KEY (department_id)
    REFERENCES departments(department_id),

    FOREIGN KEY (manager_id)
    REFERENCES employees(employee_id)
);

INSERT INTO departments
(department_id, department_name, location)
VALUES
(10, 'IT', 'Noida'),
(20, 'HR', 'Delhi'),
(30, 'Sales', 'Noida'),
(40, 'Finance', 'Delhi'),
(50, 'Marketing', 'Gurugram');

INSERT INTO employees
(employee_id, employee_name, department_id, salary, manager_id)
VALUES
(101, 'Amit', 10, 65000, NULL),
(102, 'Neha', 10, 50000, 101),
(103, 'Ravi', 20, 45000, NULL),
(104, 'Priya', 20, 55000, 103),
(105, 'Karan', 30, 40000, NULL),
(106, 'Simran', NULL, 35000, 101),
(107, 'Anjali', 10, 65000, 101),
(108, 'Vikram', NULL, 42000, NULL);

SELECT * FROM departments;

SELECT * FROM employees;

-- 1 question
select employees.employee_name, departments.department_name
from employees
inner join departments  
on employees.department_id = departments.department_id;

-- 2 question
select employees.employee_id, employees.employee_name, employees.salary, employees.manager_id, departments.department_name
from employees
left join departments  
on employees.department_id = departments.department_id;

-- 3 question
select departments.department_id, departments.department_name, employees.employee_name
from departments
left join employees 
on departments.department_id = employees.department_id;

-- 4 question
select employees.employee_id, employees.employee_name, employees.salary, employees.manager_id
from employees
left join departments  
on employees.department_id = departments.department_id
where departments.department_id is null;

-- 5 question
select departments.department_id, departments.department_name, departments.location
from departments
left join employees
on departments.department_id = employees.department_id
where employees.employee_id is null;

-- 6 question
select employees.employee_id, employees.employee_name, departments.department_name, departments.location, employees.salary
from employees
inner join departments
on employees.department_id = departments.department_id
where departments.location ='noida';

-- 7 question
select employees.employee_id, employees.employee_name, departments.department_name, employees.salary
from employees
inner join departments
on employees.department_id = departments.department_id
where departments.department_name ='it'
AND employees.salary>55000;

-- 8 question
select employees.employee_name, departments.department_name, employees.salary
from employees
left join departments
on employees.department_id = departments.department_id
order by employees.salary desc;

-- 9 question
select employees.employee_name, departments.department_name
from employees
cross join departments;

-- 10 question
select 
      e.employee_name,
	  d.department_name
from employees e
left join departments d
on e.department_id = d.department_id

union

select 
      e.employee_name,
      d.department_name
from employees e
right join departments d
on e.department_id = d.department_id;

-- Count employees in each department, including empty departments.
select 
      d.department_name,
      count(e.employee_id) as total_employees
from departments d
left join employees e
on e.department_id = d.department_id
group by d.department_id, d.department_name;      
      
-- Calculate each department’s total salary expense, showing zero for empty departments.
SELECT
    d.department_name,
    SUM(e.salary) AS total_salary
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name; 

SELECT
    d.department_name,
    CASE
        WHEN SUM(e.salary) IS NULL THEN 0
        ELSE SUM(e.salary)
    END AS total_salary
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;     

-- Find departments with at least two employees.
select
      d.department_name,
      count(e.employee_id) as total_employees
from departments d
inner join employees e
on d.department_id = e.department_id
group by d.department_id, d.department_name
having count(e.employee_id) >=2;  

-- Find the average salary for each department with employees.
select 
      d.department_name,
      avg(e.salary) as average_salary
from departments d
inner join employees e
on d.department_id = e.department_id
group by d.department_id, d.department_name; 

-- Find the highest-paid employee(s) in each department, including ties.
select
      e.employee_name,
      d.department_name,
      e.salary
from employees e
inner join departments d
on e.department_id = d.department_id
where e.salary = (
       select max(e2.salary)
       from employees e2
       where e2.department_id = e.department_id
);       

-- Find employees earning more than their department average.       
SELECT
    e.employee_name,
    d.department_name,
    e.salary
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id
WHERE e.salary > (
    SELECT AVG(e2.salary)
    FROM employees e2
    WHERE e2.department_id = e.department_id
);

-- Display every employee with their manager name, including employees without a manager.
select
      e.employee_name,
      e.employee_name as manager_name
from employees e
left join employees m
on e.manager_id = m.employee_id;      

-- Find pairs of employees working in the same department without duplicate or reversed pairs.
select
    e1.employee_name as employee1,
    e2.employee_name as employee2,
    e1.department_id
from employees e1
inner join employees e2
on e1.department_id = e2.department_id
and e1.employee_id < e2.employee_id;

-- Show all departments and only employees earning over 50,000, retaining departments with no qualifying employee.
select
    d.department_name,
    e.employee_name,
    e.salary
from departments d
left join employees e
on d.department_id = e.department_id
and e.salary > 50000;

-- Find managers with at least two direct reports.
select
    m.employee_name AS manager_name,
    count(e.employee_id) AS total_employees
from employees e
inner join employees m
on e.manager_id = m.employee_id
group by m.employee_id, m.employee_name
having count(e.employee_id) >= 2;