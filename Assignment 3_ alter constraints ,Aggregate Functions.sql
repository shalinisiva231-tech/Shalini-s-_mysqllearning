
-- MySQL – ALTER (Constraints) and Aggregate Functions:

-- 1. Write a query to add a UNIQUE constraint to the email column and drop the existing NOT NULL constraint from a column.
-- 2. Write a query to add a CHECK constraint to ensure that student age is greater than 18.
-- 3. Write a query to modify a column using ALTER TABLE and add a DEFAULT constraint with the value 'Chennai'.
-- 4. Write a query to find the SUM, AVG and COUNT of employee salaries from an employee table.

use mysqllearning;

create table employee_table(
emp_id int primary key,
emp_name varchar(50),
e_salary int,
emp_dept
);

insert into employee_table (emp_id, emp_name, e_salary) values
(101, "shiva", 30000 ),
(102, "karthi", 40000),
(103, "jai", 25000),
(104, "surya", 45000);

select * from employee_table;

select sum(e_salary) from employee_table;
select avg(e_salary) from employee_table;
select count(e_salary) from employee_table;

-- 5. Write a query to find the MAX and MIN salary from an employee table and display the total number of employees in each department.

use mysqllearning;

insert into employee_table (emp_dept) values
( ),
(),
(),
();

select max(e_salary),  from employee_table;
select min(e_salary) from employee_table;














