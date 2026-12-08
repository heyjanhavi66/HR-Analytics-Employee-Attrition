CREATE DATABASE hr_analytics;
USE hr_analytics
USE hr_analytics;

CREATE TABLE hr_attrition (
    Age INT,
    Attrition VARCHAR(10),
    BusinessTravel VARCHAR(50),
    DailyRate INT,
    Department VARCHAR(100),
    DistanceFromHome INT,
    Education INT,
    EducationField VARCHAR(100),
    EmployeeCount INT,
    EmployeeNumber INT PRIMARY KEY,
    EnvironmentSatisfaction INT,
    Gender VARCHAR(20),
    HourlyRate INT,
    JobInvolvement INT,
    JobLevel INT,
    JobRole VARCHAR(100),
    JobSatisfaction INT,
    MaritalStatus VARCHAR(30),
    MonthlyIncome INT,
    MonthlyRate INT,
    NumCompaniesWorked INT,
    Over18 VARCHAR(5),
    OverTime VARCHAR(10),
    PercentSalaryHike INT,
    PerformanceRating INT,
    RelationshipSatisfaction INT,
    StandardHours INT,
    StockOptionLevel INT,
    TotalWorkingYears INT,
    TrainingTimesLastYear INT,
    WorkLifeBalance INT,
    YearsAtCompany INT,
    YearsInCurrentRole INT,
    YearsSinceLastPromotion INT,
    YearsWithCurrManager INT);
    
-- Q1. Display the first 10 employee records.
select * from hr_attrition limit  10;

-- Q2. Count employees by attrition status.
SELECT Attrition, COUNT(*) AS employee_count FROM hr_attrition GROUP BY Attrition;

-- Q3. Count employees who left or stayed in each department.
SELECT Department, Attrition, COUNT(*) AS employee_count FROM hr_attrition GROUP BY Department, Attrition ORDER BY Department, Attrition;

-- Q4. Calculate average monthly income for each job role.
SELECT JobRole, ROUND(AVG(MonthlyIncome), 2) AS avg_monthly_income FROM hr_attrition GROUP BY JobRole ORDER BY avg_monthly_income DESC;

-- Q5. Calculate total employees, employees who left, and the overall attrition rate as a percentage.
SELECT
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
    AS employees_left,ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),2) AS attrition_rate_percentage FROM hr_attrition;
    
    #-- Q6. Find the department with the highest number of employees.
SELECT Department, COUNT(*) AS total_employees FROM hr_attrition GROUP BY Department ORDER BY total_employees DESC;

-- Q7. Calculate the average age of employees.
SELECT ROUND(AVG(Age), 2) AS average_age FROM hr_attrition;

-- Q8. Count employees who work overtime versus those who do not.
SELECT OverTime, COUNT(*) AS employee_count FROM hr_attrition GROUP BY OverTime;

-- Q9. Calculate the attrition rate for each department.
SELECT Department, COUNT(*) AS total_employees, SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),2) AS attrition_rate_percentage FROM hr_attrition GROUP BY Department ORDER BY attrition_rate_percentage DESC;

-- Q10. Find employees with more than 10 years at the company.
SELECT EmployeeNumber,Age, Department, JobRole, YearsAtCompany FROM hr_attrition WHERE YearsAtCompany > 10 ORDER BY YearsAtCompany DESC;

-- Q11. Find employees earning more than 10,000 per month.
SELECT
    EmployeeNumber,
    Department,
    JobRole,
    MonthlyIncome
FROM hr_attrition
WHERE MonthlyIncome > 10000
ORDER BY MonthlyIncome DESC;

-- Q12. Count employees who left the company by job role.

SELECT
    JobRole,
    COUNT(*) AS employees_left
FROM hr_attrition
WHERE Attrition = 'Yes'
GROUP BY JobRole
ORDER BY employees_left DESC;

-- Q13. Calculate average job satisfaction by department.

SELECT
    Department,
    ROUND(AVG(JobSatisfaction), 2) AS avg_job_satisfaction
FROM hr_attrition
GROUP BY Department
ORDER BY avg_job_satisfaction DESC;

-- Q14. Count employees who have worked at more than three companies.

SELECT
    COUNT(*) AS employees_with_multiple_jobs
FROM hr_attrition
WHERE NumCompaniesWorked > 3;

-- Q15. Find employees who left and worked overtime.

SELECT
    EmployeeNumber,
    Department,
    JobRole,
    OverTime,
    Attrition
FROM hr_attrition
WHERE Attrition = 'Yes'
  AND OverTime = 'Yes'
ORDER BY Department, JobRole;

-- Q16. Calculate the attrition rate for each job role.

SELECT
    JobRole,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        AS employees_left,
    ROUND(
        100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*),
        2
    ) AS attrition_rate_percentage
FROM hr_attrition
GROUP BY JobRole
ORDER BY attrition_rate_percentage DESC;

-- Q17. Compare attrition rates for employees who work
-- overtime and those who do not.

SELECT
    OverTime,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        AS employees_left,
    ROUND(
        100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*),
        2
    ) AS attrition_rate_percentage
FROM hr_attrition
GROUP BY OverTime;

-- Q18. Compare average monthly income by attrition status.

SELECT
    Attrition,
    ROUND(AVG(MonthlyIncome), 2) AS average_monthly_income
FROM hr_attrition
GROUP BY Attrition;

-- Q19. Find employees who left and had job satisfaction
-- scores of 1 or 2.

SELECT
    EmployeeNumber,
    Department,
    JobRole,
    JobSatisfaction,
    MonthlyIncome
FROM hr_attrition
WHERE Attrition = 'Yes'
  AND JobSatisfaction IN (1, 2)
ORDER BY JobSatisfaction, Department;

-- Q20. Compare attrition rates based on years at the company.

SELECT
    YearsAtCompany,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        AS employees_left,
    ROUND(
        100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*),
        2
    ) AS attrition_rate_percentage
FROM hr_attrition
GROUP BY YearsAtCompany
ORDER BY YearsAtCompany;

-- Q21. Calculate employee attrition rates by age group.

SELECT
    CASE
        WHEN Age < 25 THEN 'Under 25'
        WHEN Age BETWEEN 25 AND 34 THEN '25-34'
        WHEN Age BETWEEN 35 AND 44 THEN '35-44'
        WHEN Age BETWEEN 45 AND 54 THEN '45-54'
        ELSE '55 and above'
    END AS age_group,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        AS employees_left,
    ROUND(
        100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS attrition_rate_percentage
FROM hr_attrition
GROUP BY age_group
ORDER BY attrition_rate_percentage DESC;

-- Q22. Calculate attrition rates by marital status.

SELECT
    MaritalStatus,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        AS employees_left,
    ROUND(
        100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS attrition_rate_percentage
FROM hr_attrition
GROUP BY MaritalStatus
ORDER BY attrition_rate_percentage DESC;

-- Q23. Compare attrition rates by business travel frequency.

SELECT
    BusinessTravel,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        AS employees_left,
    ROUND(
        100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS attrition_rate_percentage
FROM hr_attrition
GROUP BY BusinessTravel
ORDER BY attrition_rate_percentage DESC;

-- Q24. Find employees who left with less than two years
-- in their current role.

SELECT
    EmployeeNumber,
    Department,
    JobRole,
    YearsAtCompany,
    YearsInCurrentRole,
    Attrition
FROM hr_attrition
WHERE Attrition = 'Yes'
  AND YearsInCurrentRole < 2
ORDER BY YearsInCurrentRole, YearsAtCompany;

-- Q25. Compare attrition rates by work-life balance score.

SELECT
    WorkLifeBalance,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        AS employees_left,
    ROUND(
        100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS attrition_rate_percentage
FROM hr_attrition
GROUP BY WorkLifeBalance
ORDER BY WorkLifeBalance;

-- Q26. Find the average monthly income by department.

SELECT
    Department,
    ROUND(AVG(MonthlyIncome), 2) AS avg_monthly_income
FROM hr_attrition
GROUP BY Department
ORDER BY avg_monthly_income DESC;

-- Q27. Count employees who left by job satisfaction score.

SELECT
    JobSatisfaction,
    COUNT(*) AS employees_left
FROM hr_attrition
WHERE Attrition = 'Yes'
GROUP BY JobSatisfaction
ORDER BY JobSatisfaction;

-- Q28. Calculate the percentage of employees who work overtime.

SELECT
    COUNT(*) AS total_employees,
    SUM(CASE WHEN OverTime = 'Yes' THEN 1 ELSE 0 END)
        AS overtime_employees,
    ROUND(
        100.0 * SUM(CASE WHEN OverTime = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS overtime_percentage
FROM hr_attrition;

-- Q29. Calculate attrition rates by education field.

SELECT
    EducationField,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        AS employees_left,
    ROUND(
        100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS attrition_rate_percentage
FROM hr_attrition
GROUP BY EducationField
ORDER BY attrition_rate_percentage DESC;

-- Q30. Group employees by tenure and calculate attrition rates.

SELECT
    CASE
        WHEN YearsAtCompany < 2 THEN 'Less than 2 years'
        WHEN YearsAtCompany BETWEEN 2 AND 5 THEN '2-5 years'
        WHEN YearsAtCompany BETWEEN 6 AND 10 THEN '6-10 years'
        ELSE 'More than 10 years'
    END AS tenure_group,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        AS employees_left,
    ROUND(
        100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS attrition_rate_percentage
FROM hr_attrition  
GROUP BY tenure_group
ORDER BY attrition_rate_percentage DESC;