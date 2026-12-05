-- GROUP BY
SELECT *
FROM employee_demographics;



SELECT gender, AVG(age), MAX(age), MIN(age), COUNT(age)
FROM employee_demographics
GROUP BY gender
;



SELECT occupation, salary
FROM employee_salary
GROUP BY occupation, salary
;



-- ORDER BY  ASC  DESC
SELECT *
FROM employee_demographics
ORDER BY first_name DESC
;


SELECT * 
FROM employee_demographics
ORDER BY gender DESC, age DESC
;


SELECT * 
FROM employee_demographics
ORDER BY 5 DESC, 4 DESC
;
-- using column no. (1,2,3..) 
-- not recommended



