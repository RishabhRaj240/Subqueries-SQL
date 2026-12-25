-- Subqueries

SELECT *
FROM Parks_and_Recreation.employee_demographics
WHERE employee_id IN
            (
                SELECT employee_id
                FROM Parks_and_Recreation.employee_salary
                WHERE dept_id = 1
            )
;

-- For Complete Table
SELECT first_name, salary, 
(SELECT AVG(salary)
FROM Parks_and_Recreation.employee_salary)
FROM Parks_and_Recreation.employee_salary
;

-- AVG(salary) using Subquery according to dept_id
SELECT 
    first_name,
    salary,
    dept_id,
    (SELECT AVG(salary)
    FROM Parks_and_Recreation.employee_salary AS es
    WHERE es.dept_id = s.dept_id
    ) AS avg_department_salary 
FROM Parks_and_Recreation.employee_salary AS s
;

-- GROUP BY and Aggregate Functions
SELECT gender, AVG(age), MAX(age), MIN(age), COUNT(age)
FROM Parks_and_Recreation.employee_demographics
GROUP BY gender
;

-- GROUP BY using a single agg_function
SELECT AVG(max_age)
FROM
(SELECT gender, 
AVG(age) AS avg_age,
MAX(age) AS max_age, 
MIN(age) AS min_age,
COUNT(age)
FROM Parks_and_Recreation.employee_demographics
GROUP BY gender) AS Agg_table
;