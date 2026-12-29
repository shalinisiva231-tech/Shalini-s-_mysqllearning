-- Assignment 5:
-- Stored procedure
-- 1. Stored Procedure: Create a procedure that accepts DepartmentID and returns total employees, average salary, and highest salary. 

delimiter //

create procedure get_employee_details(in p_dept varchar(50))
begin
select
count(*) as total_employees,
avg(salary) as average_salary,
max(salary) as highest_salary
from employee
where dept = p_dept;
end //

delimiter ;

call get_employee_details('IT');

-- 2. Stored Procedure: Create a procedure that performs employee insertion and display,delete

-- a) employee insertion

drop procedure insert_employee;

delimiter //

create procedure insert_employee(
in p_emp_id int,
in p_emp_name varchar(100),
in p_salary int,
in p_dept varchar(50)
)
begin
insert into employee(emp_id, emp_name, salary, dept)
values(p_emp_id, p_emp_name, p_salary, p_dept);
end //

delimiter ;

call insert_employee(101, 'arun', 25000, 'it');

select * from employee;

-- b) employee display

delimiter //

create procedure display_employee()
begin
select * from employee;
end //

delimiter ;

call display_employee();

-- c) employee delete

delimiter //

create procedure delete_employee(in p_emp_id int)
begin
delete from employee
where emp_id = p_emp_id;
end //

delimiter ;

call delete_employee(101);