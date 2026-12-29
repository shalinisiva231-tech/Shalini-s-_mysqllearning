
-- Assignment 1:
-- 1. CREATE: Create a table named Student with columns id, name, age, department and city: 
use mysqllearning;
create table student(
id tinyint,
`name` varchar(50),
age tinyint,
department varchar (50),
city varchar(200)
);

-- 2. INSERT: Insert 5 student records into the Student table.
insert into student (id, `name`, age, department, city) 
values (101, "shalini", 26, "sql", "trichy"),
       (102, "priya", 22, "java", "chennai"),
       (103, "keethi", 24, "python", "cbe"),
       (104, "shiva", 25, "flutter", "trichy"),
       (105, "prakash", 23, "powerbi", "cbe");

-- 3. UPDATE: Update the department of the student whose ID is 101 to Java.
update student
set department = "java"
where id = 101;

-- 4. DELETE: Delete the student record whose ID is 105.
delete from student
where id = 105;

-- 5. SELECT: Display all student records.
select * from student;






