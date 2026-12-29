
-- Assignment 4:
-- subquery:

create database assignement4;
use assignement4;

create table employee(
emp_id int primary key, 
emp_name varchar(100) not null, 
salary int,
dept varchar(50) 
);

select * from employee;

insert into employee (emp_id, emp_name, salary, dept) 
values (1, "shalini",55000,"IT"),
       (2, "bhavya",50000,"HR"),
       (3, "thennarasi",45000,"sales"),
       (4, "dinesh",40000,"HR"),
       (5, "priyadharshan",35000,"IT");
       
-- 1. Find employees earning more than average salary.
select avg(salary) from employee;
select * from employee  where salary > (select avg(salary) from employee);

-- 2. Find second highest salary from Employees table.
select max(salary) from employee;
select max(salary) as secondhighestsalary from employee where salary < (select max(salary) from employee);

-- 3. Find students whose age is greater than average age of all students.
create table students (
student_id int primary key,
student_name varchar (100),
age int
);
insert into students values
(1, 'Arun', 22),
(2, 'Priya', 25),
(3, 'Kumar', 20),
(4, 'Divya', 28),
(5, 'Ravi', 24);

select avg(age)from students;
select * from students where age > (select avg(age)from students);

-- 4. Find customers who placed orders above average order amount.
create table orders (
order_id int primary key,
customer_id int,
order_amount int
);
insert into orders values
(101, 1, 5000),
(102, 2, 8000),
(103, 3, 3000),
(104, 4, 10000);

select avg(order_amount) from orders;
select DISTINCT (customer_id) from orders where order_amount > (select avg(order_amount) from orders);

-- 5. Find employees working in the same department as 'Ravi'.
select dept from employee where emp_name = "Ravi";

insert into employee (emp_id, emp_name, salary, dept) 
value (6, "Ravi",70000,"IT");

select emp_name,dept from employee where dept = (select dept from employee where emp_name = "Ravi");

-- 6. Find departments having highest average salary.
select dept, avg(salary) as avg_salary from employee 
group by dept 
order by avg(salary) desc;

select max(avg_salary) from (select avg(salary) as avg_salary from employee group by dept) as dept_avg;

select dept from employee 
group by dept
having avg(salary) = (select max(avg_salary) from (select avg(salary) as avg_salary from employee group by dept) as dept_avg);





