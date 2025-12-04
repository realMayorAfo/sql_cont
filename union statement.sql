select *
from employee_demographics
union
select *
from employee_salary;

select first_name, last_name
from employee_demographics
union distinct
select first_name, last_name
from employee_salary;
# union can also be refer to as union distinct or just union
select first_name, last_name
from employee_demographics
union
select first_name, last_name
from employee_salary;

select first_name, last_name
from employee_demographics
union all
select first_name, last_name
from employee_salary;

select first_name, last_name, 'old man' Label
from employee_demographics
where age > 40 and gender = 'male'
union
select first_name, last_name, 'old lady' Label
from employee_demographics
where age > 40 and gender = 'female'
union distinct
select first_name, last_name, 'highly paid employee' as Label
from employee_salary
where salary > 60000
order by first_name, last_name;