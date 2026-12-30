CREATE DATABASE ai_automation_analysis;
USE ai_automation_analysis;

SELECT COUNT(*) AS total_rows FROM work_tasks;
ALTER TABLE work_tasks ADD COLUMN task_date DATE;
SET SQL_SAFE_UPDATES = 0;
UPDATE work_tasks SET task_date = STR_TO_DATE(date, '%Y-%m-%d');

SELECT task_id, date, task_date FROM work_tasks LIMIT 5;


-- Q1. How many tasks does each department have, and how much money can be saved?

SELECT
    department,
    COUNT(*) AS total_tasks,
    ROUND(SUM(total_hours_per_month), 1) AS total_hours,
    ROUND(SUM(potential_hours_saved), 1) AS hours_saved,
    ROUND(SUM(potential_money_saved)) AS money_saved
FROM work_tasks
GROUP BY department
ORDER BY money_saved DESC;


-- Q2. How many tasks fall under Full Automation, AI + Human, and Human Only?

SELECT
    correct_decision,
    COUNT(*) AS total_tasks,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM work_tasks), 1) AS percentage,
    ROUND(SUM(total_hours_per_month), 1) AS total_hours,
    ROUND(SUM(potential_hours_saved), 1) AS hours_saved,
    ROUND(SUM(potential_money_saved)) AS money_saved
FROM work_tasks
GROUP BY correct_decision
ORDER BY money_saved DESC;


-- Q3. Which 10 tasks save the most money?

SELECT
    task_id,
    task_name,
    department,
    correct_decision,
    ROUND(total_hours_per_month, 1) AS total_hours,
    ROUND(potential_hours_saved, 1) AS hours_saved,
    ROUND(potential_money_saved) AS money_saved
FROM work_tasks
ORDER BY money_saved DESC
LIMIT 10;


-- Q4. Which task category saves the most money?

SELECT
    task_category,
    COUNT(*) AS total_tasks,
    ROUND(SUM(total_hours_per_month), 1) AS total_hours,
    ROUND(SUM(potential_hours_saved), 1) AS hours_saved,
    ROUND(SUM(potential_money_saved)) AS money_saved,
    ROUND(AVG(repetitiveness_score), 2) AS avg_repetitiveness
FROM work_tasks
GROUP BY task_category
ORDER BY money_saved DESC;


-- Q5. In each department, how many tasks are Full Automation, AI + Human, and Human Only?

SELECT
    department,
    COUNT(*) AS total_tasks,
    SUM(CASE WHEN correct_decision = 'Full Automation' THEN 1 ELSE 0 END) AS full_automation,
    SUM(CASE WHEN correct_decision = 'AI + Human' THEN 1 ELSE 0 END) AS ai_human,
    SUM(CASE WHEN correct_decision = 'Human Only' THEN 1 ELSE 0 END) AS human_only,
    ROUND(SUM(potential_money_saved)) AS money_saved
FROM work_tasks
GROUP BY department
ORDER BY money_saved DESC;


-- Q6. How do employees feel about the tasks in each decision group?

SELECT
    correct_decision,
    employee_sentiment,
    COUNT(*) AS total_tasks,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (PARTITION BY correct_decision), 1) AS percentage
FROM work_tasks
GROUP BY correct_decision, employee_sentiment
ORDER BY correct_decision, total_tasks DESC;


-- Q7. How do tasks and potential savings change month by month?

SELECT
    DATE_FORMAT(task_date, '%Y-%m') AS month,
    COUNT(*) AS total_tasks,
    ROUND(SUM(total_hours_per_month), 1) AS total_hours,
    ROUND(SUM(potential_hours_saved), 1) AS hours_saved,
    ROUND(SUM(potential_money_saved)) AS money_saved
FROM work_tasks
GROUP BY month
ORDER BY month;

