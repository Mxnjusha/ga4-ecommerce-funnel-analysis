WITH first_week AS (
  SELECT
    user_pseudo_id,
    DATE_TRUNC(MIN(PARSE_DATE('%Y%m%d', event_date)), WEEK) AS cohort_week
  FROM `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
  GROUP BY user_pseudo_id
),
active_weeks AS (
  SELECT DISTINCT
    user_pseudo_id,
    DATE_TRUNC(PARSE_DATE('%Y%m%d', event_date), WEEK) AS active_week
  FROM `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
),
counts AS (
  SELECT
    f.cohort_week,
    DATE_DIFF(a.active_week, f.cohort_week, WEEK) AS weeks_later,
    COUNT(DISTINCT a.user_pseudo_id) AS users
  FROM first_week f
  JOIN active_weeks a USING (user_pseudo_id)
  GROUP BY 1, 2
)
SELECT
  cohort_week,
  weeks_later,
  users,
  ROUND(100 * users / FIRST_VALUE(users) OVER (PARTITION BY cohort_week ORDER BY weeks_later), 1) AS retention_pct
FROM counts
ORDER BY cohort_week, weeks_later;
