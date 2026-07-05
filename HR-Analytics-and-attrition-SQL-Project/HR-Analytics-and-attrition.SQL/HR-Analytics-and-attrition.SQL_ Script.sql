/* Database Creation */
create database hr_anlytics;

use hr_anlytics;

/* Import data and table creation */
select * from hr_analytics;


/* Find Duplicate Employees */
SELECT  EmpID,
COUNT(*)
FROM hr_analytics
GROUP BY EmpID
HAVING COUNT(*)>1;


/* Exploratory Data Analysis */
/* Total Employees */
SELECT COUNT(*) AS TotalEmployees
FROM hr_analytics;


/* Active Employees */
SELECT COUNT(*) AS ActiveEmployees
FROM hr_analytics
WHERE attrition='No';


/* Attrition Count */
SELECT COUNT(*) AS Attrition_Count
FROM  hr_analytics
WHERE attrition='Yes';


/* Attrition Rate */
SELECT ROUND(
SUM(attrition='Yes')*100/COUNT(*),2
) AS AttritionRate
FROM hr_analytics;


/*	Average Salary */
SELECT ROUND(AVG(MonthlyIncome),2) AS AverageSalary
FROM hr_analytics;


/* Average Age */
SELECT ROUND(AVG(age),1)
FROM hr_analytics;


/* Department-wise Employee Count */
SELECT
department,
COUNT(*) AS Employees
FROM hr_analytics
GROUP BY department;


/* Department-wise Attrition Rate */
SELECT
department,
COUNT(*) as TotalEmployees,
SUM(attrition='Yes') AttritionCount,
ROUND(
SUM(attrition='Yes')*100/COUNT(*),2
) AttritionRate
FROM  hr_analytics
GROUP BY department
ORDER BY AttritionRate DESC;


/* Highest Paying Departments */
SELECT
department,
ROUND(AVG(Monthlyrate),2) AvgSalary
FROM hr_analytics
GROUP BY department
ORDER BY AvgSalary DESC;


/* Overtime vs Attrition */
SELECT
OverTime,
COUNT(*) AS Employees,
SUM(Attrition='Yes') AS AttritionCount,
ROUND(SUM(Attrition='Yes')*100/COUNT(*),2) AS AttritionRate
FROM hr_analytics
GROUP BY OverTime;


/* Salary Slab vs Attrition */
SELECT
SalarySlab,
COUNT(*) AS Employees,
SUM(Attrition='Yes') AS AttritionCount,
ROUND(SUM(Attrition='Yes')*100/COUNT(*),2) AS AttritionRate
FROM hr_analytics
GROUP BY SalarySlab
ORDER BY AttritionRate DESC;


/* Business Travel vs Attrition */
SELECT
BusinessTravel,
COUNT(*) AS Employees,
SUM(Attrition='Yes') AS AttritionCount,
ROUND(SUM(Attrition='Yes')*100/COUNT(*),2) AS AttritionRate
FROM hr_analytics
GROUP BY BusinessTravel;


/* Age Group vs Attrition */
SELECT
AgeGroup,
COUNT(*) AS Employees,
SUM(Attrition='Yes') AS AttritionCount,
ROUND(SUM(Attrition='Yes')*100/COUNT(*),2) AS AttritionRate
FROM hr_analytics
GROUP BY AgeGroup
ORDER BY AttritionRate DESC;


/* Gender-wise Employee Distribution */
SELECT
Gender,
COUNT(*) AS Employees
FROM hr_analytics
GROUP BY Gender;


/* Gender-wise Attrition */
SELECT
Gender,
COUNT(*) AS Employees,
SUM(Attrition='Yes') AS AttritionCount,
ROUND(SUM(Attrition='Yes')*100/COUNT(*),2) AS AttritionRate
FROM hr_analytics
GROUP BY Gender;


/* Average Salary by Department */
SELECT
Department,
ROUND(AVG(MonthlyIncome),2) AS AvgSalary
FROM hr_analytics
GROUP BY Department
ORDER BY AvgSalary DESC;


/* Top 10 Highest Paid Employees */
SELECT
EmpID,
Department,
JobRole,
MonthlyIncome
FROM hr_analytics
ORDER BY MonthlyIncome DESC
LIMIT 10;

/* Employee Working Years in Company USING CASE */
SELECT EmpID,TotalWorkingYears,
CASE
WHEN TotalWorkingYears < 5 THEN '0-5 Years'
WHEN TotalWorkingYears BETWEEN 5 AND 10 THEN '5-10 Years'
WHEN TotalWorkingYears BETWEEN 11 AND 20 THEN '11-20 Years'
ELSE '20+ Years'
END AS ExperienceGroup
FROM hr_analytics;


/* Employees Who Have Worked in More Than One Company */
SELECT
EmpID,
JobRole,
NumCompaniesWorked
FROM hr_analytics
WHERE NumCompaniesWorked > 1
ORDER BY NumCompaniesWorked DESC;


/* Employee Count by Job Level */
SELECT
JobLevel,
COUNT(*) AS Employees
FROM hr_analytics
GROUP BY JobLevel
ORDER BY JobLevel;


/* Employees with More Than 10 Years of Experience */
SELECT
EmpID,
JobRole,
Department,
TotalWorkingYears
FROM hr_analytics
WHERE TotalWorkingYears > 10
ORDER BY TotalWorkingYears DESC;


/* Rank employees by salary */
SELECT
EmpID,
Department,
JobRole,
MonthlyIncome,
RANK() OVER(ORDER BY MonthlyIncome DESC) AS SalaryRank
FROM hr_analytics;


/* Salary Category using CASE */
SELECT
CASE
    WHEN MonthlyIncome < 5000 THEN 'Low Salary'
    WHEN MonthlyIncome BETWEEN 5000 AND 10000 THEN 'Medium Salary'
    ELSE 'High Salary'
END AS SalaryCategory,
COUNT(*) AS Employees
FROM hr_analytics
GROUP BY SalaryCategory;