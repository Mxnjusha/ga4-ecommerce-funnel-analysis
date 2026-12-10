WITH user_steps AS (
  SELECT
    user_pseudo_id,
    ANY_VALUE(device.category) AS device,
    MAX(IF(event_name = 'view_item', 1, 0)) AS viewed,
    MAX(IF(event_name = 'add_to_cart', 1, 0)) AS added_to_cart,
    MAX(IF(event_name = 'purchase', 1, 0)) AS purchased
  FROM `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
  GROUP BY user_pseudo_id
)
SELECT
  device,
  SUM(viewed) AS viewed_users,
  SUM(added_to_cart) AS cart_users,
  SUM(purchased) AS buyers,
  ROUND(100 * SAFE_DIVIDE(SUM(purchased), SUM(viewed)), 2) AS view_to_buy_pct
FROM user_steps
GROUP BY device
ORDER BY viewed_users DESC;
