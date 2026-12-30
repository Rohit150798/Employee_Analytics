CREATE DATABASE employee_analytics;

CREATE TABLE employee_data (
	employee_id VARCHAR (50) UNIQUE,
	employee_name VARCHAR (100),
	department VARCHAR (50),
	city VARCHAR (50),
	age INT,
	experiance_years INT,
	annual_salary INT,
	performance_rating DECIMAL (10,2),
	performance_level VARCHAR (50),
	employee_type VARCHAR (50),
	gender VARCHAR (10)
);

-- Import Table 
COPY employee_data
FROM 'C:\PGImport\03_Employee_Analytics.csv'
DELIMITER ','
CSV HEADER;

SELECT * FROM employee_data;

-- 1. Total Employee
SELECT COUNT (*) AS total_employee
FROM employee_data;

-- 2. Department-wise employee count
SELECT 
	department,
	COUNT (*) AS employee_count
FROM employee_data
GROUP BY department
ORDER BY employee_count DESC;

-- 3. Department-wise average salary
SELECT
	department,
	ROUND(AVG(annual_salary), 2) AS avg_salary
FROM employee_data
GROUP BY department
ORDER BY avg_salary DESC;

-- 4. Department-wise total salary expense
SELECT 
	department,
	SUM (annual_salary) AS total_salary_expense
FROM employee_data
GROUP BY department
ORDER BY total_salary_expense DESC;

-- 5. City-wise employee distribution
SELECT
	city,
	COUNT (*) AS employee_count
FROM employee_data
GROUP BY city
ORDER BY employee_count DESC;

-- 6. Gender-wise employee count
SELECT
	gender,
	COUNT (*) AS employee_count
FROM employee_data
GROUP BY gender;

-- 7. Gender-wise average salary
SELECT
	gender,
	ROUND(AVG(annual_salary), 2) AS avg_salary
FROM employee_data
GROUP BY gender;

-- 8. Employement type analysis
SELECT	
	employee_type,
	COUNT (*) AS employee_count,
	ROUND(AVG(annual_salary), 2) AS avg_salary
FROM employee_data
GROUP BY employee_type
ORDER BY employee_count DESC;

-- 9. Average experiance
SELECT
	ROUND(AVG(experiance_years), 2) AS avg_experiance
FROM employee_data;

-- 10. Experiance-wise salary relationship
SELECT
	experiance_years,
	ROUND(AVG(annual_salary), 2) AS avg_salary,
	COUNT (*) AS employee_count
FROM employee_data
GROUP BY experiance_years
ORDER BY experiance_years;

-- 11. Most experinced employees
SELECT
	employee_name,
	department,
	experiance_years,
	annual_salary
FROM employee_data
ORDER BY experiance_years DESC
LIMIT 10;

-- 12. Average age by department
SELECT
	department,
	ROUND(AVG(age), 2) AS avg_age
FROM employee_data
GROUP BY department
ORDER BY avg_age DESC;

-- 13. Age Groups
SELECT
	CASE
		WHEN age < 25 THEN 'Under 25'
		WHEN age BETWEEN 25 AND 34 THEN '25-34'
		WHEN age BETWEEN 35 AND 44 THEN '35-44'
		WHEN age >= 45 THEN '45+'
	END AS age_group,
	COUNT (*) AS employee_count
FROM employee_data
GROUP BY age_group
ORDER BY employee_count DESC;

-- 14. Performance level distribution
SELECT
	performance_level,
	COUNT (*) AS employee_count
FROM employee_data
GROUP BY performance_level
ORDER BY employee_count DESC;

-- 15. Average rating by department
SELECT 
	department,
	ROUND(AVG(performance_rating), 2) AS avg_rating
FROM employee_data
GROUP BY department
ORDER BY avg_rating DESC;

-- 16. Top performers
SELECT
	employee_name,
	department,
	performance_rating,
	performance_level,
	annual_salary
FROM employee_data
ORDER BY performance_rating DESC
LIMIT 10;

-- 17. Performance vs Salary
SELECT
	performance_level,
	COUNT (*) AS employee_count,
	ROUND(AVG(annual_salary), 2) AS avg_salary,
	ROUND(AVG(performance_rating), 2) AS avg_performance_rating
FROM employee_data
GROUP BY performance_level
ORDER BY avg_performance_rating DESC;

-- 18. Experiance vs Salary
SELECT
	CASE
		WHEN experiance_years < 2 THEN '0-1 Years'
		WHEN experiance_years BETWEEN 2 AND 5 THEN '2-5 Years'
		WHEN experiance_years BETWEEN 6 AND 10 THEN '6-10 Years'
		ELSE '10+ Years'
	END AS experiance_group,
	COUNT (*) AS employee_count,
	ROUND(AVG(annual_salary), 2) AS avg_salary
FROM employee_data
GROUP BY experiance_group
ORDER BY avg_salary;

-- 19. Highest Salary employees
SELECT
	employee_name,
	department,
	annual_salary,
	experiance_years,
	performance_rating
FROM employee_data
ORDER BY annual_salary DESC
LIMIT 10;

-- 20. Lowest Salary employees
SELECT
	employee_name,
	department,
	annual_salary,
	experiance_years,
	performance_rating
FROM employee_data
ORDER BY annual_salary ASC
LIMIT 10;

-- 21. Highest paid employee in Department
SELECT *
FROM (
	SELECT 
		employee_name,
		department,
		annual_salary,
		RANK() OVER(
				PARTITION BY department
				ORDER BY annual_salary DESC
		) AS salary_rank
	FROM employee_data
) t
WHERE salary_rank = 1;

-- 22. Department performance ranking
SELECT 
	department,
	ROUND(AVG(performance_rating), 2) AS average_rating,
	RANK() OVER(
			ORDER BY AVG(performance_rating) DESC
		) AS department_rank
FROM employee_data
GROUP BY department;

-- 23. Salary quartile analysis
SELECT 
	employee_name,
	department,
	annual_salary,
	NTILE(4) OVER(
		ORDER BY annual_salary DESC
	) AS salary_quartile
FROM employee_data;

-- 24. High performer but low salary
SELECT
	employee_name,
	department,
	performance_rating,
	annual_salary,
	experiance_years
FROM employee_data
WHERE performance_rating >= 4
ORDER BY annual_salary;

-- 25. Long experiance but low performance
SELECT
	employee_name,
	department,
	experiance_years,
	performance_rating,
	annual_salary
FROM employee_data
WHERE experiance_years >= 5
	AND performance_rating < 3
ORDER BY experiance_years DESC;

-- 26. Department salary vs performance
SELECT
	department,
	COUNT(*) AS employee,
	ROUND(AVG(annual_salary), 2) AS avg_salary,
	ROUND(AVG(performance_rating), 2) AS avg_performance,
	ROUND(AVG(experiance_years), 2) AS avg_experiance
FROM employee_data
GROUP BY department
ORDER BY avg_performance DESC;

-- 27. Complete employee dashboard query
SELECT
	COUNT(*) AS total_employee,
	ROUND(AVG(age), 2) AS avg_age,
	ROUND(AVG(experiance_years), 2) AS avg_experiance,
	ROUND(AVG(annual_salary), 2) AS avg_salary,
	SUM(Annual_salary) AS total_annual_salary,
	ROUND(AVG(performance_rating), 2) AS avg_performance
FROM employee_data;	
	
	