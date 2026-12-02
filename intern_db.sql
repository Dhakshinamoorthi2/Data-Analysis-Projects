create database employee_db;
use employee_db;

create table employee_table(
emp_id int,
emp_names varchar(20),
emp_age int,
emp_gender varchar(10),
emp_salary decimal(10),
emp_experi decimal,
emp_depart varchar(10)
);
insert into employee_table
(emp_id,emp_names,emp_age,emp_gender,emp_salary,emp_experi,emp_depart)
values
(1,'sendhil',31,'male',30000,3,'it'),
(2,'guna',29,'male',29000,2,'hr'),
(3,'velu',30,'male',30000,4,'tm'),
(4,'tambi',33,'male',35000,4,'it')
;
use employee_db;
create table employee_table_2
(emp_id int,
emp_names_2 varchar(20),
emp_depart_id int,
emp_birth int);
insert into employee_table_2
(emp_id,emp_names_2,emp_depart_id,emp_birth)
values
(1,'pyshco',101,2001),
(2,'kumar',420,2003),
(3,'naina',202,1999),
(4,'sombu',360,2002)