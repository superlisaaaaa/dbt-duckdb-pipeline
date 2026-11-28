SELECT 
DATE_TRUNC('month',search_date) AS month,
search_term as role,
count(*) AS postings
from {{ ref('job_postings') }}
group by month, role
ORDER BY month, role