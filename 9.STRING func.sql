-- STRING FUNCTION

SELECT LENGTH('skyfall');

SELECT first_name, LENGTH(first_name)
FROM employee_demographics
ORDER BY 2
;

SELECT UPPER('sky');
SELECT LOWER('SKY');

SELECT first_name, UPPER(first_name)
FROM employee_demographics
;


-- TRIM, LTRIM, RTRIM
SELECT RTRIM('        sky       ');


-- LEFT, RIGHT
SELECT first_name, LEFT(first_name, 4), RIGHT(first_name, 4)
FROM employee_demographics;

-- SUBSTRING(column, start (1,2..), how many)
SELECT first_name, SUBSTRING(first_name, 3, 2), SUBSTRING(birth_date, 6, 2) AS birth_month
FROM employee_demographics;


-- REPLACE
SELECT first_name, REPLACE(first_name, 'a', 'z')
FROM employee_demographics;
-- replaces a to z case-sensitive


-- LOCATE(x, in Alexander)
SELECT LOCATE('x', 'Alexander');

SELECT first_name, LOCATE('An', first_name)
FROM employee_demographics;


-- CONCAT combines
SELECT first_name, last_name, CONCAT(first_name, ' ', last_name) AS full_name
FROM employee_demographics;


