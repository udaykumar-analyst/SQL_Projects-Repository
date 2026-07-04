/* Project Title:
 Social Media Usage and Mental Health Analysis Using SQL

 Description:
 This project analyzes the relationship between social media
 usage and teenagers' mental health using SQL queries.

 Skills Used:
  Database Creation
  Data Exploration
  Aggregate Functions
  GROUP BY
  ORDER BY
  HAVING
  CASE Statement
  Filtering
  Analytical Queries */


/* CREATE DATABASE */
CREATE DATABASE teen_mental_health;

USE teen_mental_health;


/* VIEW DATASET */
SELECT *
FROM teen_mental_health_dataset;


/* DATA EXPLORATION */
/*Total number of records */
SELECT COUNT(*) AS total_records
FROM teen_mental_health_dataset;


/* Distinct age values */
SELECT COUNT(DISTINCT age) AS distinct_ages
FROM teen_mental_health_dataset;


/* Check NULL values */
SELECT
COUNT(*) AS total_rows,
COUNT(age) AS age_not_null,
COUNT(gender) AS gender_not_null,
COUNT(platform_usage) AS platform_not_null,
COUNT(screen_time_before_sleep) AS screen_time_not_null,
COUNT(sleep_hours) AS sleep_not_null,
COUNT(stress_level) AS stress_not_null,
COUNT(anxiety_level) AS anxiety_not_null
FROM teen_mental_health_dataset;


/* AGGREGATE FUNCTIONS */
/* Total screen time before sleep */
SELECT SUM(screen_time_before_sleep) AS total_screen_time
FROM teen_mental_health_dataset;


/* Maximum screen time */
SELECT MAX(screen_time_before_sleep) AS max_screen_time
FROM teen_mental_health_dataset;


/* Minimum screen time */
SELECT MIN(screen_time_before_sleep) AS min_screen_time
FROM teen_mental_health_dataset;


/* Average age */
SELECT ROUND(AVG(age)) AS average_age
FROM teen_mental_health_dataset;


/* PLATFORM ANALYSIS */
/* Total users by platform */
SELECT
platform_usage,
COUNT(*) AS total_users
FROM teen_mental_health_dataset
GROUP BY platform_usage
ORDER BY total_users DESC;


/* Platform with highest users */
SELECT
platform_usage,
COUNT(*) AS total_users
FROM teen_mental_health_dataset
GROUP BY platform_usage
ORDER BY total_users DESC
LIMIT 1;


/* Instagram users */
SELECT COUNT(*) AS instagram_users
FROM teen_mental_health_dataset
WHERE platform_usage='Instagram';


/* GENDER ANALYSIS */
/* Average sleep hours by gender */
SELECT
gender,
ROUND(AVG(sleep_hours),2) AS average_sleep
FROM teen_mental_health_dataset
GROUP BY gender;


/* ANXIETY ANALYSIS */
/* Average anxiety level by platform */
SELECT
platform_usage,
ROUND(AVG(anxiety_level),2) AS average_anxiety
FROM teen_mental_health_dataset
GROUP BY platform_usage
ORDER BY average_anxiety DESC;


/* Number of students with high anxiety */
SELECT COUNT(*) AS high_anxiety_students
FROM teen_mental_health_dataset
WHERE anxiety_level >=8;


/* SLEEP ANALYSIS */
/* Students sleeping less than 6 hours */
SELECT COUNT(*) AS students_less_than_6_hours_sleep
FROM teen_mental_health_dataset
WHERE sleep_hours <6;


/* AGE ANALYSIS */
/* Number of students by age */
SELECT
age,
COUNT(*) AS total_students
FROM teen_mental_health_dataset
GROUP BY age
ORDER BY age;


/* HAVING CLAUSE */
/* Platforms having more than 50 users */
SELECT
platform_usage,
COUNT(*) AS total_users
FROM teen_mental_health_dataset
GROUP BY platform_usage
HAVING COUNT(*) >50;


/* CASE STATEMENT */
SELECT
CASE
WHEN sleep_hours <6 THEN 'Poor Sleep'
WHEN sleep_hours BETWEEN 6 AND 8 THEN 'Average Sleep'
ELSE 'Good Sleep'
END AS sleep_category,
COUNT(*) AS total_students
FROM teen_mental_health_dataset
GROUP BY sleep_category;


/* FINAL SUMMARY QUERIES */
/* Average Screen Time */
SELECT ROUND(AVG(screen_time_before_sleep),2) AS avg_screen_time
FROM teen_mental_health_dataset;


/* Average Sleep Hours */
SELECT ROUND(AVG(sleep_hours),2) AS avg_sleep_hours
FROM teen_mental_health_dataset;


/* Average Stress Level */
SELECT ROUND(AVG(stress_level),2) AS avg_stress_level
FROM teen_mental_health_dataset;


/* Average Anxiety Level */
SELECT ROUND(AVG(anxiety_level),2) AS avg_anxiety_level
FROM teen_mental_health_dataset;