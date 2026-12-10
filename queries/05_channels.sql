WITH by_user AS (
  SELECT
    user_pseudo_id,
    ANY_VALUE(traffic_source.medium) AS channel,
    MAX(IF(event_name = 'purchase', 1, 0)) AS purchased,
    SUM(IFNULL(ecommerce.purchase_revenue, 0)) AS revenue
  FROM `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
  GROUP BY user_pseudo_id
)
SELECT
  channel,
  COUNT(*) AS users,
  SUM(purchased) AS buyers,
  ROUND(100 * SAFE_DIVIDE(SUM(purchased), COUNT(*)), 2) AS conversion_pct,
  ROUND(SUM(revenue), 0) AS total_revenue,
  ROUND(SAFE_DIVIDE(SUM(revenue), COUNT(*)), 2) AS revenue_per_user
FROM by_user
GROUP BY channel
ORDER BY users DESC;
