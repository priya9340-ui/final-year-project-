CREATE DATABASE JobMarketAnalytics;
USE JobMarketAnalytics;

# Average Salary by Job Role 

SELECT job_title,
ROUND(AVG(salary_in_usd),2) avg_salary
FROM ds_salaries
GROUP BY job_title
ORDER BY avg_salary DESC;

# Top 10 Highest Paying Roles 

SELECT job_title,
AVG(salary_in_usd) salary
FROM ds_salaries
GROUP BY job_title
ORDER BY salary DESC
LIMIT 10;

# Salary by Experience Level

SELECT experience_level,
AVG(salary_in_usd) avg_salary
FROM ds_salaries
GROUP BY experience_level;

# Remote vs Onsite Salary

SELECT remote_ratio,
AVG(salary_in_usd)
FROM  ds_salaries
GROUP BY remote_ratio;

# Highest Paying Countries

SELECT company_location,
AVG(salary_in_usd) avg_salary
FROM  ds_salaries
GROUP BY company_location
ORDER BY avg_salary DESC;


# Company Size Analysis

SELECT company_size,
AVG(salary_in_usd)
FROM ds_salaries
GROUP BY company_size;


# Employment Type Analysis

SELECT employment_type,
AVG(salary_in_usd)
FROM ds_salaries
GROUP BY employment_type;

# Year Wise Salary Growth

SELECT work_year,
AVG(salary_in_usd)
FROM  ds_salaries
GROUP BY work_year;

# Most Common Roles

SELECT job_title,
COUNT(*) total_jobs
FROM ds_salaries
GROUP BY job_title
ORDER BY total_jobs DESC;

# Salary Distribution

SELECT salary_in_usd
FROM ds_salaries;

# Window Function

SELECT
job_title,
salary_in_usd,
RANK() OVER(
PARTITION BY job_title
ORDER BY salary_in_usd DESC
) salary_rank
FROM ds_salaries;


# Subquery

SELECT *
FROM ds_salaries
WHERE salary_in_usd >
(
SELECT AVG(salary_in_usd)
FROM ds_salaries
);

# 

