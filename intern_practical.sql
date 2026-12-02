#----PRACTTICAL T8ASKS----NO_1
#Display all column
select *
from employee_db.employee_table
;
#Display name and age column
select *
from employee_db.employee_table
;
#Show names as employee names
select emp_names as employee_name
from employee_db.employee_table
;
#Unique value
select distinct emp_salary
from employee_db.employee_table
;
#annual salary
select  emp_names,emp_salary,sum(emp_salary*12) as annual_salary
from employee_db.employee_table
group by emp_names,emp_salary
;
SELECT emp_names, emp_salary * 12 AS annual_salary 
FROM employee_db.employee_table;

#----WHEN CASE----

select emp_names,emp_salary,
case
when emp_salary >=35000 then 'high'
when emp_salary >=30000 then 'medium'
else 'low'
end as emp_new_salary
from employee_db.employee_table
order by emp_salary desc
;
select emp_age
from employee_db.employee_table;
select emp_names,emp_age,
case
when emp_age >=32 then 'old'
when emp_age >=29 then 'normal'
else 'young'
end as age_categories
from employee_db.employee_table
;
select emp_names,emp_salary,
case
when emp_salary <=29000 then 'not_eligible'
else 'eligible'
end as bonus_catogories
from employee_db.employee_table
;
#----JOINS----
#inner join
select emp_names,emp_names_2
from employee_db.employee_table as tab1 inner join employee_table_2 as tab2
on tab1.emp_id=tab2.emp_id
;
select *
from employee_db.employee_table as tab1 inner join employee_table_2 as tab2
on tab1.emp_id=tab2.emp_id;

select emp_names,emp_depart,emp_depart_id
from employee_db.employee_table as tab1 inner join employee_table_2 as tab2
on tab1.emp_id=tab2.emp_id
;
select emp_names,emp_names_2,emp_depart,emp_depart_id,emp_salary
from employee_db.employee_table as tab1 inner join employee_table_2 as tab2
on tab1.emp_id = tab2.emp_id