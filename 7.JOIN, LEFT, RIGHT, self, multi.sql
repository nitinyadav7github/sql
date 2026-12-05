-- Joins
SELECT *
FROM employee_demographics;

SELECT *
FROM employee_salary;

SELECT d.employee_id, age, occupation
FROM employee_demographics AS d
INNER JOIN employee_salary AS s
	ON d.employee_id = s.employee_id
;
-- default JOIN means INNER JOIN




-- OUTER JOIN
-- LEFT OUTER or just LEFT, RIGHT
SELECT *
FROM employee_demographics AS d
LEFT OUTER JOIN employee_salary AS s
	ON d.employee_id = s.employee_id
;

SELECT *
FROM employee_demographics AS d
RIGHT JOIN employee_salary AS s
	ON d.employee_id = s.employee_id
;


-- Self JOIN
SELECT s1.employee_id AS emp_santa,
s1.first_name AS first_name_santa,
s1.last_name AS last_name_santa,
s2.employee_id AS emp_name,
s2.first_name AS first_name,
s2.last_name AS last_name
FROM employee_salary AS s1
JOIN employee_salary AS s2
	ON s1.employee_id + 1 = s2.employee_id
;



-- Joining multiple table together
SELECT *
FROM parks_departments;

SELECT *
FROM employee_demographics AS d
JOIN employee_salary AS s
	ON d.employee_id = s.employee_id
JOIN parks_departments AS pd
	ON s.dept_id = pd.department_id
;
