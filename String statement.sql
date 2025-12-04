# string functions

select length('forward');

select first_name, length(first_name) 
from employee_demographics
order by 2 ;

select upper('flower');
select lower('GRATEFUL');

select first_name, upper(first_name) as CapitalName
from employee_demographics;

select trim('       greatness      ');
select rtrim('     greatness      ');
select ltrim('    greatness     ');

select first_name,
right(first_name, 2),
left(first_name, 2)
from employee_demographics;

select first_name, last_name,
substring(first_name, 3, 2),
birth_date,
substring(birth_date,6,2) month_of_birth,
substring(birth_date, 9, 2) day_of_birth,
substring(birth_date,1, 4) year_of_birth
from employee_demographics;

# replace and Locate
select first_name,
replace(first_name, 'a', 'Z')
from employee_demographics;

select first_name, locate('y', first_name)
from employee_demographics;

#concert
select first_name, last_name,
concat(first_name,' ', last_name) Full_name
from employee_demographics;