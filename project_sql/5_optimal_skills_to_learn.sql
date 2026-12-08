/* Question: What are the most optimal skills to learn(aka its in demand and a high paying skill?)
 - Identify skills in high demand and associated with high average salaries for Data Analyst roles
 - Concentrate on remote positions with specified salaries
 - Why? Target skills that offers job security like high demand and financial benefits high salaries,
 offering strategic insights for career development in data analysis */

WITH demand_skills AS (
    SELECT 
        skills_dim.skills,
        skills_dim.skill_id,
        COUNT(skills_job_dim.job_id) as demand_count
    FROM job_postings_fact jp
    INNER JOIN skills_job_dim ON jp.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE 
        job_title_short = 'Data Analyst' AND 
        job_work_from_home = TRUE AND
        salary_year_avg IS NOT NULL
    GROUP BY skills_dim.skill_id, skills_dim.skills
),average_salaries AS (
    SELECT 
        skills_dim.skills,
        skills_dim.skill_id,
        ROUND(AVG(job_postings_fact.salary_year_avg), 0) as avg_salary
    FROM job_postings_fact
    INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE 
        job_title_short = 'Data Analyst' AND 
        salary_year_avg IS NOT NULL AND 
        job_work_from_home = TRUE
    GROUP BY skills_dim.skill_id, skills_dim.skills
)
SELECT 
    ds.skills,
    ds.skill_id,
    ds.demand_count
FROM demand_skills ds
INNER JOIN average_salaries avgs ON ds.skill_id = avgs.skill_id
ORDER BY ds.demand_count DESC, avgs.avg_salary DESC
LIMIT 10;