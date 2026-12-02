SELECT * FROM employee_db.employee_table;

#where 
select emp_names,emp_salary,emp_depart
from employee_db.employee_table
where emp_salary > 29000
;
select emp_names,emp_age,emp_salary
from employee_db.employee_table
where emp_age >=30 and emp_salary > 30000
;
#in and between
select emp_names,emp_depart
from employee_db.employee_table
where emp_depart in ('it' )
;
select emp_names,emp_salary
from employee_db.employee_table
where emp_salary between 30000 and 35000
;
select *
from employee_db.employee_table
where emp_names like 'v%'
;
select*
from employee_db.employee_table
where emp_names like '%a'
;
select*
from employee_db.employee_table
where emp_names like '%i%'
;
select *
from employee_db.employee_table
where emp_names like '%t____'
;
select*
from employee_db.employee_table
where emp_gender is null
;
select*
from employee_db.employee_table
where emp_gender is not null
;

select*
from employee_db.employee_table
order by emp_age asc
;
select *
from employee_db.employee_table
order by emp_age desc
;
select*
from employee_db.employee_table
order by emp_salary
;
#AGREEGATION
#count
select count(emp_names) as name_s
from employee_db.employee_table
;
#sum
select sum(emp_salary)
from employee_db.employee_table
;
#avg
select avg(emp_salary)
from employee_db.employee_table
;
#min and max
select min(emp_salary)
from employee_db.employee_table
;
select max(emp_salary)
from employee_db.employee_table
;
#count
select count(*) as department
from employee_db.employee_table
where emp_depart = 'hr'
;
#GROUP BY 
select emp_depart,count(*) as depart
from employee_db.employee_table
group by emp_depart 
;
select emp_depart,sum(emp_salary) as salary
from employee_db.employee_table
group by emp_depart
;
select emp_depart,avg(emp_salary)
from employee_db.employee_table
group  by emp_depart
;
select emp_depart,min(emp_salary) as salary
from employee_db.employee_table
group by emp_depart;
select emp_depart,max(emp_salary) as salary
from employee_db.employee_table
group by emp_depart;

select emp_names, emp_age,count(*) as age
from employee_db.employee_table
group by emp_names,emp_age
;

#WHERE GROUPBY HAVING
select emp_names,emp_depart
from employee_db.employee_table
group by emp_names,emp_depart
having count(*) > 3 