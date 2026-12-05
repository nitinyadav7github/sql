-- WHERE clause

SELECT * 
FROM employee_salary
WHERE salary >= 50000
;

SELECT * 
FROM employee_demographics
WHERE gender != 'Male'
;


SELECT * 
FROM employee_demographics
WHERE birth_date > '1985-01-01'
;


-- logical operators
-- AND OR NOT

SELECT * 
FROM employee_demographics
WHERE birth_date > '1985-01-01'
OR NOT gender = 'Male' 
;
-- means female or bithdate > 


SELECT * 
FROM employee_demographics
WHERE (first_name = 'Leslie' AND age = 44) OR age > 60
;


-- LIKE statement
-- % and _

SELECT * 
FROM employee_demographics
WHERE first_name LIKE '%a%'
;
-- % means any times

SELECT * 
FROM employee_demographics
WHERE first_name LIKE 'a__'
;
-- _ means 1 time

SELECT * 
FROM employee_demographics
WHERE first_name LIKE 'a__%'
;


SELECT * 
FROM employee_demographics
WHERE birth_date LIKE '198%'
;