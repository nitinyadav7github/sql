-- CASE statement
SELECT first_name, 
last_name, 
age, 
CASE
	WHEN age <= 30 THEN 'Young'
    WHEN age BETWEEN 31 and 50 THEN 'Old'
    WHEN age >= 51 THEN "On death's door"
END AS age_bracket
FROM employee_demographics;


-- que, pay increase and bonus
-- < 50000 = 5%
-- > 50000 = 7%
-- finance dept = 10% bonus

SELECT first_name, last_name, salary,
CASE
	WHEN salary < 50000 THEN salary*1.05
    WHEN salary > 50000 THEN salary*1.07
    -- WHEN employee_salary.dept_id = parks_departments
END AS new_salary,
CASE
	WHEN dept_id = 6 THEN salary * 0.1
END AS bonus
FROM employee_salary
;










