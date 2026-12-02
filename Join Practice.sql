CREATE DATABASE IF NOT EXISTS join_practice;
USE join_practice;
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
INSERT INTO departments (department_id, department_name, location) VALUES
(10, 'IT', 'Noida'),
(20, 'HR', 'Delhi'),
(30, 'Sales', 'Noida'),
(40, 'Finance', 'Delhi'),
(50, 'Marketing', 'Gurugram');

INSERT INTO employees (employee_id, employee_name, department_id, salary, manager_id) VALUES
(101, 'Amit', 10, 65000, NULL),
(102, 'Neha', 10, 50000, 101),
(103, 'Ravi', 20, 45000, NULL),
(104, 'Priya', 20, 55000, 103),
(105, 'Karan', 30, 40000, NULL),
(106, 'Simran', NULL, 35000, 101),
(107, 'Anjali', 10, 65000, 101),
(108, 'Vikram', NULL, 42000, NULL);

select * from departments;
select * from employees;

# 1
select e.employee_name, d.department_name
from employees as e
inner join departments as d
on e.department_id = d.department_id;

# 2
select e.employee_name, d.department_name
from employees as e
left join departments as d
on e.department_id = d.department_id;

# 3
select e.employee_name, d.department_name
from departments as d
left join employees as e
on e.department_id = d.department_id;

# 4
select e.employee_name
from employees as e
left join departments as d
on e.department_id = d.department_id
where d.department_id is null;

# 5
select d.department_id, d.department_name
from departments d
left join employees e
on d.department_id = e.department_id
where e.employee_id is null;

# 6
select e.employee_name, d.department_name, d.location
from employees e
inner join departments d
on e.department_id = d.department_id
where d.location = 'Noida';

#7
select e.employee_name, e.salary, d.department_name
from employees e
inner join departments d
on e.department_id = d.department_id
where d.department_name = 'IT' and e.salary > 55000;

# 8
select e.employee_name, d.department_name, e.salary
from employees e
left join departments d
on e.department_id = d.department_id
order by e.salary desc, e.employee_name asc;

# 9
select e.employee_name, d.department_name
from employees e
cross join departments d;


# 10
select e.employee_name, d.department_name
from employees e
left join departments d
on e.department_id = d.department_id

union 

select e.employee_name, d.department_name
from employees e
right join departments d
on e.department_id = d.department_id;

# 11
select d.department_name, 
count(e.employee_id) as total_employees
from departments d
left join employees e
on d.department_id = e.department_id
group by d.department_id, d.department_name;

# 12
select d.department_name, coalesce(sum(e.salary),0) as total_salary
from departments d
left join employees e
on d.department_id = e.department_id
group by d.department_id, d.department_name;

# 13
select d.department_name, count(e.employee_id) as total_employees
from departments d
inner join employees e
on d.department_id = e.department_id
group by d.department_id, d.department_name
having count(e.employee_id) >= 2;

# 14
select d.department_name, avg(e.salary) as avg_salary
from departments d
inner join employees e
on d.department_id = e.department_id
group by d.department_id, d.department_name;

# 15
select e.employee_name, d.department_name, e.salary
from employees e
inner join departments d
on e.department_id = d.department_id
where e.salary = (select max(e2.salary) from employees e2 
where e2.department_id = e.department_id
);

# 16
select e.employee_name, d.department_name, e.salary
from employees e
inner join departments d
    on e.department_id = d.department_id
where e.salary > (
    select avg(e2.salary)
    from employees e2
    where e2.department_id = e.department_id
);

# 17
select 
e.employee_name as employee_name,
m.employee_name as manager_name
from employees e
left join employees m
on e.manager_id = m.employee_id;

# 18
select
    e1.employee_name as employee_1,
    e2.employee_name as employee_2,
    e1.department_id
from employees e1
inner join employees e2
    on e1.department_id = e2.department_id
   and e1.employee_id < e2.employee_id;
   
   # 19
   select d.department_name, e.employee_name, e.salary
from departments d
left join employees e
    on d.department_id = e.department_id
   and e.salary > 50000;
   
   
   # 20
   select m.employee_id, m.employee_name AS manager_name,
    count(e.employee_id) as total_reports
from employees e
inner join employees m
    on e.manager_id = m.employee_id
group by m.employee_id, m.employee_name
having count(e.employee_id) >= 2;
