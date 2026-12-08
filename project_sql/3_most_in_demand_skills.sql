/* Question: What are the most in-demand skills for data analyst positions?
 - Analyze the skills required for the top paying data analyst jobs
 - Count the frequency of each skill
 - Why? It helps identify which skills are most sought after in the job market */

SELECT 
    skills,
    COUNT(skills_job_dim.job_id) as demand_count
FROM job_postings_fact jp
INNER JOIN skills_job_dim ON jp.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE 
        job_title_short = 'Data Analyst' AND 
        job_work_from_home = TRUE
GROUP BY skills
ORDER BY demand_count DESC
LIMIT 5