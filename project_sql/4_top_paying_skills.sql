/*
Answer: What are the top skills based on salary?
- Look at the average salary associated with each skill for Data Analayst positions
- Focuses on roles with specified salaries, regardless of location
- Why? It reveals how different skills impact salary levels for Data Analysts and
    help identify the most financially rewarding skills to acquire or improve
*/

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


/*
High demand for Big Data & ML Skills: Top salaries are commanded by analysts skilled in big data 
    technologies (PySpark, Couchbase), machine learning tools (DataRobot, Jupyter), and Python libraries
    (Pandas, NumPay), reflecting the industry's high valuation of data processing and predictive
    modeling capabilities.
Software Development & Develompent Proficiency: Knowledge in development and deployment tools
    (GitLab, Kubernates, Airflow), indicates a lucrative crossover bertween data analysis and
    engineering, with a premium on skills that facilitate automation and efficient data pipeline management.
Cloud Comptuing Expretise: Familiarity with cloud and data engineering tools (Elasticsearch,
    Databricks, GCP) underscores the growing importance of cloud-based analystics environments,
    suggesting that cloud proficiency significantly boosts earing potential in data analytics.

[
  {
    "skills": "pyspark",
    "salary_average": "208172"
  },
  {
    "skills": "bitbucket",
    "salary_average": "189155"
  },
  {
    "skills": "couchbase",
    "salary_average": "160515"
  },
  {
    "skills": "watson",
    "salary_average": "160515"
  },
  {
    "skills": "datarobot",
    "salary_average": "155486"
  },
  {
    "skills": "gitlab",
    "salary_average": "154500"
  },
  {
    "skills": "swift",
    "salary_average": "153750"
  },
  {
    "skills": "jupyter",
    "salary_average": "152777"
  },
  {
    "skills": "pandas",
    "salary_average": "151821"
  },
  {
    "skills": "elasticsearch",
    "salary_average": "145000"
  },
  {
    "skills": "golang",
    "salary_average": "145000"
  },
  {
    "skills": "numpy",
    "salary_average": "143513"
  },
  {
    "skills": "databricks",
    "salary_average": "141907"
  },
  {
    "skills": "linux",
    "salary_average": "136508"
  },
  {
    "skills": "kubernetes",
    "salary_average": "132500"
  },
  {
    "skills": "atlassian",
    "salary_average": "131162"
  },
  {
    "skills": "twilio",
    "salary_average": "127000"
  },
  {
    "skills": "airflow",
    "salary_average": "126103"
  },
  {
    "skills": "scikit-learn",
    "salary_average": "125781"
  },
  {
    "skills": "jenkins",
    "salary_average": "125436"
  },
  {
    "skills": "notion",
    "salary_average": "125000"
  },
  {
    "skills": "scala",
    "salary_average": "124903"
  },
  {
    "skills": "postgresql",
    "salary_average": "123879"
  },
  {
    "skills": "gcp",
    "salary_average": "122500"
  },
  {
    "skills": "microstrategy",
    "salary_average": "121619"
  }
]
*/


