-- create database
create database if not exists SS04_ex01 ; 
use SS04_ex01 ;

-- create students
create table IF NOT EXISTS Students (
student_id int auto_increment primary key ,
full_name varchar(200) not null ,
birth_date date , 
gender BIT(1) ,
email varchar(100)
);

-- add 5 students
insert into students 
values (null , 'Trương Bá Trình'  , '1995-09-29' , 1 , 'batrinh2909@gmail.com'),
(null ,'Nguyễn Văn A ', '1996-09-17' , 1 , null ),
(null ,'Trần Văn C' , '1998-12-24' , 1 , 'nvc@gmail.com'),
(null ,'Lê Thị B', '1994-04-24' , 0 , 'ltb@gmail.com'),
(null ,'Đinh Công D' , '1994-06-30' , 1 , 'dcd@gmail.com') ;

-- select
SELECT * FROM Students;

SELECT student_id, full_name, birth_date
FROM Students
WHERE YEAR(birth_date) BETWEEN 1995 AND 1996;

SELECT student_id, full_name, birth_date , gender 
FROM Students
WHERE gender = 1 OR gender = 0;

SELECT student_id, full_name, birth_date
FROM Students
WHERE student_id IN (1, 4, 5);

UPDATE Students 
SET email = 'SS04-ex02@gmail.com' 
WHERE email IS NULL;

SELECT * FROM Students;

UPDATE Students 
SET gender = 0 
WHERE student_id = '5';

SELECT * FROM Students ; 

DELETE FROM Students 
WHERE student_id = '3';

SELECT * FROM Students ; 

SELECT student_id, full_name, birth_date
FROM Students
WHERE email IS NULL;
SELECT * FROM Students ; 

SELECT student_id, full_name, birth_date
FROM Students
WHERE gender = 0;

