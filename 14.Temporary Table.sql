-- Temporary Tables
-- only meanwhile a session, close mysql -> gone

-- tables visible only at session they are created
-- useful to stores intermediate result of complex queries
-- 2 ways to create  (2nd better)



-- 1st way
CREATE TEMPORARY TABLE temp_table
(
	first_name varchar(50),
    last_name varchar(50),
    fav_movie varchar(100)
);
SELECT * 
FROM temp_table;

INSERT INTO temp_table
VALUES ('Nitin', 'Yadav', 'Ironman');	-- then run it to insert

SELECT * 
FROM temp_table;



SELECT *
FROM employee_salary;
-- 2nd way better

CREATE TEMPORARY TABLE salar_over_50k
SELECT *
FROM employee_salary
WHERE salary >= 50000;

SELECT *
FROM salar_over_50k;












