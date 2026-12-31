
-- Assignment 6:

create database assignment_6;
use assignment_6;

-- SQL Questions - DDL, DML, DQL & Constraints:
-- DDL Questions:

-- Q1. Create a STUDENT table with Student_ID, Name, Department, and Phone_Number. Student_ID must be the PRIMARY KEY.
create table student(
student_id int primary key,
`name` varchar(50) not null,
department varchar(100),
phone_number varchar(10) unique
);

-- Q2. Add a new column Email to the EMPLOYEE table.
alter table Employee 
add column email varchar(50);

-- Q3. Remove the Temporary_Address column from the CUSTOMER table.
alter table customer drop column temporary_address;

-- Q4. Rename the table TEACHER_DETAILS to STAFF_DETAILS.
rename table teacher_details to staff_details;

-- Q5. Create a PATIENT table with Patient_ID as PRIMARY KEY and Age greater than 0.
create table patient(
patient_id int primary key,
age int check (age>0)
);

-- DML Questions
-- Q6. Insert a new product record into the PRODUCTS table.
insert into products (pro_id, pro_name, pro_price, ex_date)
values (101, "sunscreen", 500, "2027-12-31");

-- Q7. Increase the salary of employee ID 101 by 5000.
update employee
set salary = salary+5000
where emp_id = 101;

-- Q8. Delete the patient record whose Patient_ID is 205.
delete from patient
where patient_id = 205;

-- Q9. Update all student department names from 'IT' to 'Information Technology'.
update student
set department = "Information Technology"
where department = "IT";

-- Q10. Correct the wrong department name in the EMPLOYEE table using UPDATE query.
update employee
set department = "correct department name"
where emp_name = "employee name";

-- DQL Questions
-- Q11. Display all employee records whose salary is greater than 50000.
select * from employee where salary > 50000;

-- Q12. Display only Book_Name and Author_Name from the BOOKS table.
select book_name , author_name from books;

-- Q13. Display all products sorted by price in descending order.
select * from products order by price desc;

-- Q14. Count the total number of students in each department using GROUP BY.
select department, count(student_name) as total_students 
from student
group by department;

-- Q15. Display all passengers whose ticket status is 'Confirmed'.
select * from passanger where ticket_status = "confirmed";

-- Constraints Questions
-- Q16. Ensure every Employee_ID in the EMPLOYEE table is unique.
alter table employee add constraint  unique_employee unique key (employee_id);

-- Q17. Ensure student age cannot be less than 18 using CHECK constraint.
alter table student add constraint age_checking check (age >=18);

-- Q18. Ensure Account_Number cannot contain NULL values.
alter table bank modify column account_number int not null;

-- Q19. Connect STUDENT and COURSE tables using FOREIGN KEY constraint.
alter table student 
add constraint fk_course
foreign key (course_id)
references course (course_id);

-- Q20. Delete all records from the ATTENDANCE table without deleting the table structure.
truncate table attendance;

