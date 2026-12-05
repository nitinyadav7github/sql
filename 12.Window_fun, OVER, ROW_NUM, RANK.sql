-- WINDOW func   OVER(PARTITION BY gender)

-- normally
SELECT gender, AVG(salary) AS avg_salary
FROM employee_demographics AS d
JOIN employee_salary AS s
	ON d.employee_id = s.employee_id
GROUP BY gender
;


-- window fun
SELECT d.first_name, d.last_name, gender, AVG(salary) OVER()
FROM employee_demographics AS d
JOIN employee_salary AS s
	ON d.employee_id = s.employee_id
;


SELECT d.first_name, d.last_name, gender, AVG(salary) OVER(PARTITION BY gender)
FROM employee_demographics AS d
JOIN employee_salary AS s
	ON d.employee_id = s.employee_id
;


-- rolling total
SELECT d.first_name, d.last_name, gender, s.salary,
SUM(salary) OVER(PARTITION BY gender ORDER BY d.employee_id) AS ROLLING_TOTAL
FROM employee_demographics AS d
JOIN employee_salary AS s
	ON d.employee_id = s.employee_id
;


-- ROW_NUMBER()
SELECT d.employee_id, d.first_name, d.last_name, gender, s.salary,
ROW_NUMBER() OVER(PARTITION BY gender ORDER BY salary DESC)
FROM employee_demographics AS d
JOIN employee_salary AS s
	ON d.employee_id = s.employee_id
;


-- RANK acc to order by, 
-- duplicate same no., next no. position wise
SELECT d.employee_id, d.first_name, d.last_name, gender, s.salary,
ROW_NUMBER() OVER(PARTITION BY gender ORDER BY salary DESC) AS row_num,
RANK() OVER(PARTITION BY gender ORDER BY salary DESC) AS rank_num,
DENSE_RANK() OVER(PARTITION BY gender ORDER BY salary DESC) AS dense_rank_num 	-- dense rank next no.
FROM employee_demographics AS d
JOIN employee_salary AS s
	ON d.employee_id = s.employee_id
;





