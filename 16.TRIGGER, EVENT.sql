-- TRIGGERS and EVENTS

SELECT *
FROM employee_demographics;

SELECT *
FROM employee_salary;
-- emp_id 2 Ron is in salary and not in demographic
-- we want to automatically update demogr. if we change in salary table
-- trigger happens when an event takes place
-- an event takes place when it is schedule


-- TRIGGER
DELIMITER $$
CREATE TRIGGER employee_insert
	AFTER INSERT ON employee_salary
    FOR EACH ROW
BEGIN
	INSERT INTO employee_demographics (employee_id, first_name, last_name)
    VALUES (NEW.employee_id, NEW.first_name, NEW.last_name);
END $$
DELIMITER ;

INSERT INTO employee_salary (employee_id, first_name, last_name, occupation, salary, dept_id)
VALUES (13, 'Nitin', 'Yadav', 'Entertainment 720 CEO', 1000000, NULL);




-- EVENT
SELECT *
FROM employee_demographics;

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

SHOW VARIABLES LIKE 'event%';








