create database practice;
use practice;

create table dept (
	dept_id int primary key,
    dname varchar(20)
);

create table student (
	rollno int primary key,
    name varchar(20)  not null,
    marks int check (marks between 0 and 100),
    email varchar(30) unique,
    dept_id int,
    foreign key (dept_id) references dept(dept_id)
);

desc dept;
desc student;

insert into dept values 
(1, 'CS'),
(2, 'IT'),
(3, 'Mech');

insert into student ( rollno, name, marks, dept_id)
values (1, 'Amit', 80, 1),
(2, 'Riya', 90, 2),
(3, 'Karan', 60, 1),
(4, 'Neha', 75, NULL),
(5, 'Raj', 55, 2);

select * from student;
select name, marks from student;
select name AS student_name from student;

select * from student where marks > 70;
select * from student where marks >= 60 AND marks <= 80;
select * from student where marks between 60 and 80;
select * from student where rollno = 1 OR rollno = 2;
select * from student where rollno in (1, 2, 5);
select * from student where name like 'A%';		-- starts with A
select * from student where name like '%a';		-- ends with a
select * from student where name like '_a%';	-- 2nd letter alter
select * from student where dept_id is null;
select * from student where dept_id is not null;
select * from student where NOT marks > 70; 		-- NOT flips the condition
select * from student where dept_id <> 1;			-- <> means "not equal to"

select * from student order by marks desc;		-- sort highest to lowest (asc = low to high, the default)