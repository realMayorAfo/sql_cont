# case statement 
select first_name,
last_name,
age,
case
	when age <= 30 then 'young'
    when age between 31 and 50 then 'Getting old'
    when age >= 50 then 'Go and retire'
end Age_bracket
from employee_demographics;

select *
from employee_salary;

#if salary is <50000 raise is 5%,if salary is >50000 raise is 7%, finace dept 10% raise
select first_name,
last_name,
salary,
case
	when salary < 50000 then salary + (salary * 0.05)
    when salary > 50000 then salary +(salary *0.07)
end New_salary,
case
	when dept_id = 6 then salary * 0.10
end Bonus
from employee_salary;