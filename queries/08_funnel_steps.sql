WITH user_steps AS (
  SELECT
    user_pseudo_id,
    MAX(IF(event_name = 'view_item', 1, 0))      AS viewed,
    MAX(IF(event_name = 'add_to_cart', 1, 0))    AS added_to_cart,
    MAX(IF(event_name = 'begin_checkout', 1, 0)) AS started_checkout,
    MAX(IF(event_name = 'purchase', 1, 0))       AS purchased
  FROM `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
  GROUP BY user_pseudo_id
)
SELECT 1 AS step_order, 'Viewed product' AS step, SUM(viewed) AS users FROM user_steps
UNION ALL
SELECT 2, 'Added to cart', SUM(added_to_cart) FROM user_steps
UNION ALL
SELECT 3, 'Started checkout', SUM(started_checkout) FROM user_steps
UNION ALL
SELECT 4, 'Purchased', SUM(purchased) FROM user_steps
ORDER BY step_order;
