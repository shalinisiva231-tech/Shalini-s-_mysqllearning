
-- 1. Student Database – DDL, DML and Constraints
-- Create a database named college. Create a table student with the following columns: student_id, student_name, age, email, department and phone. 
-- Apply PRIMARY KEY, NOT NULL, UNIQUE and CHECK constraints. Insert 5 student records and update one student's department.

create database college;

use college;

create table student(
student_id int primary key auto_increment, 
student_name varchar(100) not null, 
age int check (age>=18), 
email varchar(200) unique,
department varchar(100) default "not assigned",
phone bigint unique
);

insert into student (student_id, student_name, age, email, department, phone) 
values (101, "pooja",24,"xxx@gmail.com","cse", 1234567890),
       (102, "divya",22,"yyy@gmail.com","ece", 1234567891),
       (103, "ravi",18,"zzz@gmail.com","eee", 1234567892),
       (104, "kumar",19,"aaa@gmail.com","mech", 1234567893),
       (105, "abi",24,"bbb@gmail.com","cse", 1234567895);

update student
set department = "mech"
where student_id = 101;


-- 2. Employee Database – DDL and DML
-- Create an employee table with emp_id, emp_name, salary, joining_date and city. Perform the following operations:
-- Insert 5 employee records.
-- Update the salary of one employee.
-- Delete an employee record.
-- Add a new column experience.
-- Modify the salary column datatype.

create database employeedb;
use employeedb;

create table employee(
emp_id int primary key, 
emp_name varchar(100) not null, 
salary int check (salary>=18000), 
joining_date date unique,
city varchar(100) not null
);

select * from employee;

insert into employee (emp_id, emp_name, salary, joining_date, city) 
values (201, "pooja",24000,"2026-12-04","chennai"),
       (202, "divya",22000,"2026-12-14","trichy"),
       (203, "ravi",18000,"2026-12-06","cbe"),
       (204, "kumar",19000,"2026-12-13","selam"),
       (205, "abi",24000,"2026-12-10","karur");
       
       update employee
       set salary = 30000
       where emp_id = 203;
       
       delete from employee;
       
       alter table employee add column experience int; 
       
       alter table employee modify column salary float;
       
-- 3. Product Database – DQL
-- Create a product table with product_id, product_name, price, quantity and category. Insert 5 records and write SELECT queries to:

-- * Display all products.
-- * Display products with price greater than 1000.
-- * Display products belonging to a particular category.
-- * Display products using BETWEEN. // optional
-- * Sort products by price in descending order.// optional

create database productdb;

use productdb;

create table product(
product_id int primary key, 
product_name varchar(100) not null, 
price int check (price>=1500), 
quantity int,
category varchar(100)
);

insert into product (product_id, product_name, price, quantity, category) 
values (101, "laptop", 24000, 10, "electronics"),
       (102, "tablet", 22000, 14, "medicine"),
       (103, "tv", 18000, 12, "electronics"),
       (104, "cooker", 19000, 5, "Vessels"),
       (105, "facewash", 1500, 3, "skincare");
       
	   select * from product;
    
       select * from product 
       where price>1000;
       
       select * from product where category = "electronics";
       
       select * from product 
       where price between 1500 and 20000;
       
       select * from product order by price desc;
       
-- 4. Bank Database – DCL and TCL
-- Create an account table with account_id, account_holder, balance and branch. Perform the following operations:
-- * Grant SELECT and INSERT permissions to a user.
-- * Revoke INSERT permission.
-- * Start a transaction.
-- * Insert two account records.
-- * Create a SAVEPOINT.
-- * Update an account balance.
-- * Perform ROLLBACK TO SAVEPOINT.
-- * Commit the transaction.

create database bankdb;

use bankdb;

create table account(
account_id int primary key, 
account_holder varchar(200), 
balance int,
branch varchar(50)
);

select * from account;

grant select, insert on account to "shalinisiva";

revoke insert on account from "shalinisiva";

use bankdb;
start transaction;
insert into account (account_id, account_holder, balance, branch) value (112, "keerthi", 40000, "salem");
savepoint insert1;
insert into account (account_id, account_holder, balance, branch) value (113, "siva", 60000, "cbe");
savepoint insert2;
update account set balance = 20000 where account_id = 113;
savepoint update1;

rollback to insert1;

commit;

-- 5. Hospital Database – All SQL Commands and Constraints:
-- Create a database named hospital. Create a patient table with patient_id, patient_name, age, email, doctor_id and fees.
-- Apply the following constraints:
-- * PRIMARY KEY
-- * NOT NULL
-- * UNIQUE
-- * CHECK
-- * DEFAULT

create database hospital;

use hospital;

create table patient(
patient_id int primary key, 
patient_name varchar(100) not null, 
age int check (age>=18), 
email varchar(200) unique, 
doctor_id int default ("doctor id not assigned"),
fees int 
);

select * from patient;




       
       
       




       










