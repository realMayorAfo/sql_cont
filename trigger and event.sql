-- Trigger and Event 

select *
from employee_salary;

select*
from employee_demographics;


Delimiter $$
CREATE TRIGGER employee_insert
	AFTER INSERT ON employee_salary
    FOR EACH ROW
BEGIN
	INSERT INTO employee_demographics (employee_id, first_name, Last_name)
    VALUES (NEW.employee_id, NEW.first_name, NEW.last_name);
END $$
Delimiter ;

INSERT INTO employee_salary (employee_id, first_name, last_name, occupation, salary, dept_id)
VALUES (13, 'Josephine', 'Adedolapo', 'Visual Assistant', 75000, NULL );



-- EVENTS
SELECT *
from employee_demographics;

DELIMITER $$
CREATE EVENT delete_retirees
ON SCHEDULE EVERY 30 SECOND
DO
BEGIN
	DELETE
    FROM employee_demographics
    WHERE age >= 60;
END $$
DELIMITER ;
