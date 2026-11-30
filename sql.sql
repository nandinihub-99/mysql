
drop database if exists company_db;
CREATE DATABASE company_db;
USE company_db;


CREATE TABLE departments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100)
);


CREATE TABLE employees (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    salary DECIMAL(10,2),
    department_id INT,
    join_date DATE,
    manager_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(id),
    FOREIGN KEY (manager_id) REFERENCES employees(id)
);


INSERT INTO departments (name) VALUES
('HR'),
('Sales'),
('Engineering'),
('Finance'),
('Marketing');

INSERT INTO employees (name, salary, department_id, join_date, manager_id) VALUES

('Bob', 60000, 1, '2021-03-22', NULL),         -- id = 1 (Manager)
('Alice', 50000, 1, '2020-01-15', 1),          -- id = 2
('Ivan', 40000, 1, '2018-09-03', 1),           -- id = 3


('David', 70000, 2, '2020-07-12', NULL),       -- id = 4 (Manager)
('Charlie', 55000, 2, '2019-11-05', 4),        -- id = 5
('John', 50000, 2, '2019-12-11', 4),           -- id = 6
('Ken', 65000, 2, '2021-11-05', 4),            -- id = 7


('Frank', 85000, 3, '2022-04-01', NULL),       -- id = 8 (Manager)
('Eve', 72000, 3, '2021-01-10', 8),            -- id = 9
('Leo', 100000, 3, '2023-01-01', 8),           -- id = 10


('Heidi', 95000, 4, '2022-06-30', NULL),       -- id = 11 (Manager)
('Grace', 65000, 4, '2020-08-19', 11);         -- id = 12

select * from employees;
select * from departments;

select *from employees
where salary > @avg_salary;

select*from
employees
where salary > (select avg(salary) from employees);
select department_id,count(department_id)
from employees
group by department_id 
having count (department_id)>2;

select name 
from department
where id in (select department_id
from employees

group by department_id
having count(*) > 2);


select*from employees 
where salary = (select max(salary) from emplyoees);


select*from employees
where department_id=2;

select department_id
                     from employees
                     where name = "john"

select*
from employees
where department_id=(select department_id
                     from employees
                     where name = "john");

select*
from employees
where join_date > "2018-09-03";

select min(join_date)
from employees
where department_id=1;

select*
from employees
where join_date > (select min(join_date)
from employees
where department_id=1);

select *
from employees
where salary=(select max(salary)
from employees
where salary < (select max(salary)
from employees
)
);
select*
from employees
where salary < (select max(salary)
from employees
where salary < (select max(salary) from employees));


