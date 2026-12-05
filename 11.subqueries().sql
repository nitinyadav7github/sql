-- SUBQUERIES
SELECT *
FROM employee_demographics
WHERE employee_id IN 
			(SELECT employee_id
				FROM employee_salary
                WHERE dept_id = 1)
;


SELECT first_name, salary, 
		(SELECT AVG(salary)
			FROM employee_salary) AS avg_salary
FROM employee_salary;



SELECT gender, AVG(age), MAX(age), MIN(age), COUNT(age)
FROM employee_demographics
GROUP BY gender
;


-- back tick ` ` if u dont rename MAX(age) and use it again for AVG()
SELECT AVG(max_age) 
FROM
(SELECT gender, 
AVG(age) as avg_age, 
MAX(age) as max_age, 
MIN(age) as min_age, 
COUNT(age) as count_age
FROM employee_demographics
GROUP BY gender) AS aggr_table
;






