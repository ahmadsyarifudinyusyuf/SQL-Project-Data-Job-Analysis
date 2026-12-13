/*
Question: What are the most in-demand skills for Data Analysts?
- Join job postings to inner join table similar to query 2
- Identify the top 5 in-demand skills for a Data Analyst.
- Focus on all job postings.
- Why? Retrieve the top 5 skills with the highest demand in the job market,
    providing insights into the most valuable skills for job seekers.
*/

WITH remote_job_skills AS (
    SELECT
        skills_job_dim.skill_id,
        COUNT(*) AS skill_count
    FROM
        skills_job_dim
    INNER JOIN
        job_postings_fact ON job_postings_fact.job_id = skills_job_dim.job_id
    WHERE
        job_postings_fact.job_work_from_home IS TRUE AND
        job_postings_fact.job_title_short = 'Data Analyst'
    GROUP BY
        skills_job_dim.skill_id
)

SELECT
    skills_dim.skill_id,
    skills_dim.skills AS skill_name,
    skill_count
FROM
    remote_job_skills
INNER JOIN skills_dim ON skills_dim.skill_id = remote_job_skills.skill_id
ORDER BY
    skill_count DESC
LIMIT 5;

/* Use either of the two queries—you can use the one above or the one below, 
    as both yield the same result.
*/

SELECT
    skills_dim.skills,
    COUNT(skills_job_dim.job_id) AS demand_count
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_postings_fact.job_title_short = 'Data Analyst' AND
    job_postings_fact.job_work_from_home IS TRUE
GROUP BY
    skills_dim.skills
ORDER BY
    demand_count DESC
LIMIT 5;