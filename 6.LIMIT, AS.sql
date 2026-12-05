-- LIMIT & ALIASING
-- limit means how many rows u want in output

SELECT *
FROM employee_demographics
LIMIT 3
;



SELECT *
FROM employee_demographics
ORDER BY age DESC
LIMIT 2, 1					-- start with 3rd and take 1 row only
;



-- Aliasing 
-- to change name of column
SELECT gender, AVG(age) AS avg_age
FROM employee_demographics
GROUP BY gender
HAVING avg_age > 40
;


