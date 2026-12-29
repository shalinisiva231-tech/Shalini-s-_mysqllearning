
-- Assignement 3:
-- MySQL 
-- ALTER (Constraints) and Aggregate Functions:
-- 1. Write a query to add a UNIQUE constraint to the email column and drop the existing NOT NULL constraint from a column.
-- Add email column with UNIQUE constraint

alter table employee_table
add column email varchar(100) unique;

-- Drop NOT NULL constraint from emp_name column

alter table employee_table
add column emp_name varchar(50) null;

-- Check table structure

desc employee_table;

show create table employee_table;

-- 2. Write a query to add a CHECK constraint to ensure that student age is greater than 18.

alter table student_table
add constraint chk_age
check (age > 18);


-- 3. Write a query to modify a column using ALTER TABLE and add a DEFAULT constraint with the value 'Chennai'.

alter table employee_table
modify column emp_dept varchar(100) default 'Chennai';

-- 4. Write a query to find the SUM, AVG and COUNT of employee salaries from an employee table.

select sum(e_salary) from employee_table;
select avg(e_salary) from employee_table;
select count(e_salary) from employee_table;

-- 5. Write a query to find the MAX and MIN salary from an employee table and display the total number of employees in each department.

-- Find Maximum Salary

select MAX(e_salary) as Maximum_Salary
from employee_table;

-- Find Minimum Salary

select MIN(e_salary) as Minimum_Salary
from employee_table;

-- Find Department-wise Employee Count

select
    emp_dept,
    COUNT(*) as Total_Employees
from employee_table
group by emp_dept;



