# subqueries
select *
from employee_demographics
where employee_id In 
				(select employee_id
					from empl
                    oyee_salary
                    where dept_id = 1
);

# select statement
select first_name, salary,
(select avg(salary)
from employee_salary
)
from employee_salary;

#for more advance calculation
select avg(avg_age),
avg(max_age),
avg(min_age),
avg(count_age)
from
	(select gender,
	avg(age) avg_age,
	max(age) max_age,
	min(age) min_age,
	count(age) count_age
from employee_demographics
group by gender
) Agre_table
;