-- CTEs   common table expressions
-- we can use CTE only immediately after creation


WITH CTE_Example (Gender, Avg_sal, Max_sal, Min_sal, Count_sal) AS -- () for column names
(
SELECT gender, AVG(salary) avg_sal, MAX(salary) max_sal, MIN(salary) min_sal, COUNT(salary) count_sal
FROM employee_demographics AS d
JOIN employee_salary AS s
	ON d.employee_id = s.employee_id
GROUP BY gender
)
SELECT * -- AVG(avg_sal)
FROM CTE_Example
;


-- old subquery version
-- CTE is better
SELECT AVG(avg_sal)
FROM (
SELECT gender, AVG(salary) avg_sal, MAX(salary) max_sal, MIN(salary) min_sal, COUNT(salary) count_sal
FROM employee_demographics AS d
JOIN employee_salary AS s
	ON d.employee_id = s.employee_id
GROUP BY gender
) AS example_subquery
;




WITH CTE_Example AS
(
	SELECT employee_id, gender, birth_date
    FROM employee_demographics
    WHERE birth_date > '1985-01-01'
),
CTE_Example2 AS
(
	SELECT employee_id, salary
	FROM employee_salary
    WHERE salary > 50000
)
SELECT *
FROM CTE_Example AS cte1
JOIN CTE_Example2 AS cte2
	ON cte1.employee_id = cte2.employee_id
;





















