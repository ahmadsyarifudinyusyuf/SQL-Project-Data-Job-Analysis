# Intoduction
Dive into the data job market! Focusing on data analyst roles, this project explores top-paying jobs, in-demand skills, and where high demand meets high salary in data analytics.

SQL queries? Check them our here: [project_sql](/project_sql/)

# Background
Drive by a quest to navigate the data analyst job market more effectively, this project was born from a desire to pinpoint top-paid and in-demand skills, streamlining others work to find optimal jobs.

Data hails from [Luke Barousse's SQL Course](https://lukebarousse.com/sql). It's packed with insights on job titles, salaries, locations, and essential skills.

## The questions I wanted to answer through my SQL queries were:
1. What are the top-paying data analyst jobs?
2. What skills are required from these top-paying jobs?
3. What are the most in demand for data analyst?
4. Which skills are associated with higher salaries?
5. What are the most optimal skillls to learn?

# Tools I Used
For my deep dive into the data analyst job market, I harnessed the power of several key tools:
- **SQL:** The backbone of my analystis allowing me to query the database and unearth critical insights.
- **PostgreSQL:** The chosen database management system, ideal for handling the job posting data.
- **Visual Studio Code (VS Code):** My go-to for database management and ecevuting SQL Queries.
- **Git & GitHub:** Essential for version control and sharing my SQL scripts and analysis, ensuring collaboration and project tracking.

# The Analysis
Each query for this project aimed at investigating specific of the data analyst job market. Here'w how I approached each question:

### 1. Top Paying Data Analyst Job
To identify the highest-paying roles, I filtered data analyst positions by average yearly salary and location, focusing on remote jobs. This query highlight the high paying opportunities in the field.
```sql
    SELECT
        job_postings_fact.job_id,
        job_postings_fact.job_title,
        job_postings_fact.salary_year_avg,
        company_dim.name AS company_name
    FROM
        job_postings_fact
    LEFT JOIN
        company_dim ON job_postings_fact.company_id = company_dim.company_id
    WHERE
        job_title_short = 'Data Analyst' AND
        job_location ='Anywhere' AND
        salary_year_avg IS NOT NULL AND
        job_work_from_home IS TRUE
    ORDER BY   
        salary_year_avg DESC
    LIMIT 10
```
Here's the breakdown of the top data analyst jobs in 2023:
- **Wide Salary Range:** Top-paying Data Analyst roles span from $184,000 to $650,000, with a median of $211,000 and a mean of $264,506. A gap driven almost entirely by a single $650,000 outlier at Mantys.
- **Cross-Industry Demand & Niche Specialization:** High compensation is not restricted to Big Tech (Meta, Pinterest). Healthcare (Uclahealthcareers, $217K), telecom (AT&T, $255.8K), fintech (SmartAsset, $186K–$205K), and autonomous vehicles (Motional, $189K) all appear in the top 10. Specialized domains—such as Marketing, AV Performance Analysis, and Enterprise Risk Management (ERM)—also command strong premiums.
-**Seniority Drives Top Compensation:** Six of the ten roles explicitly hold leadership or principal-level titles—three Director / Associate Director positions (Meta, AT&T, Inclusively) and three Principal Data Analyst roles (two at SmartAsset, one at Motional). Reaching the $200K+ bracket usually requires moving into management or principal individual-contributor tracks.

![Top Paying Roles](assets\Top_paying_job.webp)
*Bar graph visualizing the salary for the top 10 salaries for data analyst; Gemini generated this graph from my SQL query result*

### 2. Top Paying skills on Data Analayst Job.
To uderstand what skills are required for the top-paying jobs, I joined the job postings with the skills data, providing insights into what employers value for high-compensation roles.
```sql
WITH top_paying_jobs AS (
    SELECT
        job_postings_fact.job_id,
        job_postings_fact.job_title,
        job_postings_fact.salary_year_avg,
        company_dim.name AS company_name
    FROM
        job_postings_fact
    LEFT JOIN
        company_dim ON job_postings_fact.company_id = company_dim.company_id
    WHERE
        job_title_short = 'Data Analyst' AND
        job_location ='Anywhere' AND
        salary_year_avg IS NOT NULL AND
        job_work_from_home IS TRUE
    ORDER BY   
        salary_year_avg DESC
    LIMIT 10
)

SELECT
    top_paying_jobs.*,
    skills_dim.skills
FROM top_paying_jobs
INNER JOIN skills_job_dim ON top_paying_jobs.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
ORDER BY
    salary_year_avg DESC;
```
Here's the breakdown of the most demanded skills for the 10 highest paying data analyst job in 2023:
- **SQL** is leading with a bold count of 8
- **Python** follows closely with a blod count of 7
- **Tableau** is also highly sought after, with a bold count of 6
- Other skills like **R, Snowflake, Pandas, and Excell** show varying degrees of demand.

![Top Paying Skills](assets\Top_demand_skill.jpeg)
*Bar graph visualizing the skills for the top 10 paying Data Analayst Job; Gemini generated this graph from my SQL query result*

### 3. Top Demanded Skills on Data Analaysts.
This query helped identify the most frequenlty requested in job postings, directiung focus to areas with high demand
```sql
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
```
Here's the breakdown the most demanded skills for data analyst in 2023:
- **SQL** and **Excel** remain fundamental, emphasizing the need for strong foundational skills in data processing and spreadsheet manipulation.
- **Programming** and **Visualization Tools** like **Pyhton, Tableau,** and **Power BI** are essential, pointing towards the increasing importance of technical skills in data storytelling and decision support.

| Skills    | Demand Count |
| ----------|--------------|
| SQL       | 7291         |
| Excel     | 4611         |
| Python    | 4330         |
| Tableau   | 3745         |
| Power BI  | 2609         |

*Table of the demand for the top 5 skills in data analyst job postings*

### 4. Skills Based on Salary
Exploring the average salaries associated with differend skills revealed wich skills are the highest paying. Here's the query that I used to.
```sql
SELECT
    skills_dim.skills,
    ROUND(AVG(job_postings_fact.salary_year_avg), 0) AS salary_average
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_postings_fact.job_title_short = 'Data Analyst' AND
    job_postings_fact.salary_year_avg IS NOT NULL AND
    job_postings_fact.job_work_from_home IS TRUE
GROUP BY
    skills_dim.skills
ORDER BY
    salary_average DESC
LIMIT 25
```
- **High demand for Big Data & ML Skills:** Top salaries are commanded by analysts skilled in big data technologies (PySpark, Couchbase), machine learning tools (DataRobot, Jupyter), and Python libraries (Pandas, NumPay), reflecting the industry's high valuation of data processing and predictive modeling capabilities.
- **Software Development & Develompent Proficiency:** Knowledge in development and deployment tools (GitLab, Kubernates, Airflow), indicates a lucrative crossover bertween data analysis and engineering, with a premium on skills that facilitate automation and efficient data pipeline management.
- **Cloud Comptuing Expretise:** Familiarity with cloud and data engineering tools (Elasticsearch, Databricks, GCP) underscores the growing importance of cloud-based analystics environments, suggesting that cloud proficiency significantly boosts earing potential in data analytics.

![Top Paying Skills](assets\top_paying_skills.jpeg)
*Bar graph visualizing the skills for the top 10 Paying skills on Data Analayst; Gemini generated this graph from my SQL query result*

### 5. Top Optimal Skills on Data Analyst Jobs.
Combining insights from demand and salary data, this query aimed to pinpoint skills that are both in high demand and high salaries, offering a strategic focuis for skill development.
```sql
WITH skills_demand AS(
    SELECT
        skills_dim.skill_id,
        skills_dim.skills,
        COUNT(skills_job_dim.job_id) AS demand_count
    FROM job_postings_fact
    INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE
        job_postings_fact.job_title_short = 'Data Analyst' AND
        job_postings_fact.job_work_from_home IS TRUE AND
        job_postings_fact.salary_year_avg IS NOT NULL
    GROUP BY
        skills_dim.skill_id
),  average_salary AS (
    SELECT
        skills_dim.skill_id,
        skills_dim.skills,
        ROUND(AVG(job_postings_fact.salary_year_avg), 0) AS avg_salary
    FROM job_postings_fact
    INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE
        job_postings_fact.job_title_short = 'Data Analyst' AND
        job_postings_fact.salary_year_avg IS NOT NULL AND
        job_postings_fact.job_work_from_home IS TRUE
    GROUP BY
        skills_dim.skill_id    
)

SELECT
    skills_demand.skill_id,
    skills_demand.skills,
    demand_count,
    avg_salary
FROM
    skills_demand
INNER JOIN average_salary ON skills_demand.skill_id = average_salary.skill_id
WHERE
    demand_count > 50
ORDER BY
    avg_salary DESC,
    demand_count DESC
LIMIT 25;
```
- The Optimal **Big Three(SQL, Python, Tableau):**  These three skills hit the sweet spot of 230+ job postings and $97K–$101K+ average salaries. SQL is the clear demand leader (398 postings—55% more than #2 Excel), while Python tops the list in pay ($101,397) with the third-highest demand.
- Programming Languages Break the $100K Mark: Python ($101,397) and R ($100,499) are the only two skills in this optimal tier to average over $100,000. Moving beyond spreadsheets into programming adds roughly $13K–$14K in average annual salary compared to Excel ($87,288).

| Rank | Skill | Demand Count | Avg. Salary | Category |
| :---: | :--- | :---: | :---: | :--- |
| 1 | **Python** | 236 | $101,397 | Programming |
| 2 | **R** | 148 | $100,499 | Programming |
| 3 | **Tableau** | 230 | $99,288 | BI / Visualization |
| 4 | **SAS*** | 63 | $98,902 | Statistical Software |
| 5 | **Power BI** | 110 | $97,431 | BI / Visualization |
| 6 | **SQL** | 398 | $97,237 | Database / Querying |
| 7 | **PowerPoint** | 58 | $88,701 | Office / Presentation |
| 8 | **Excel** | 256 | $87,288 | Spreadsheet |

# What I learned 
Throughout this adventure, I've turbocharged my SQL toolkit with some serious firepower:
- **Complex Query Crafting:** Mastered the art of advanced SQL, merging tables like a pro and wielding WITH clause for ninja-level temp table maneuvers.
- **Data Aggregation:** Got cozy with GROUP BY and turned aggregate functions like COUNT() and AVG() into my data-summarizing sidekicks.
- **Analystical Wizardry:** Leveled up my real-world puzzle-solving skills, turning questions into actionable, insightful SQL queries.

# Conclusion
### Insight
From the analysis, serveral general insights emerged:
1. **Top-paying Data Analyst Jobs:** Span from $184,000 to $650,000, with a median of $211,000 and a mean of $264,506. A gap driven almost entirely by a single $650,000 outlier at Mantys.
2. **Skills for Top-Paying Jobs:** High-paying data analyst jos require advanced proficiency in SQL, suggesting it's critical skill for earning a top salary.
3. **Most In-Demand Skills:** SQL is also the most demand skill in the data analyst job market, thus making it essential for a job seekers.
4. **Skills with Higher Salaries:** Specialized skills, such as **SVN** and **Slidity**, are associated with the highest average salaries, indicating a premium on expertise.
5. **Optimal Skills for Job Market value:** SQL leads in demand and offers for a high average salary, positioning it as one of the most optimal skills for data analysts to learn to maiximize their market value.

### Closing Thoughts
This project enhanced my SQL skills and provided valuable insights into the data analyst job market. The findings from the analysis serve as a guide to prioritizing skill development and job search efforts. Aspiring data analysts can better position themselves in a competitive job market by focusing on high-demand, high-salary skills. This exploration highlight the importance of continuous learning and adaptation to emerging trends in the field of data analytics.