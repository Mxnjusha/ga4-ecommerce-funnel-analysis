# Google Merch Store: Funnel, Channel & Retention Analysis

**Business question:** Where do shoppers drop out before buying, which channels bring the most valuable visitors, and how many come back?

**[View the interactive dashboard](https://datastudio.google.com/reporting/ec4b3e38-c01e-4ca8-abc0-b7bc7b00060f)**

![Dashboard](dashboard.png)

---

## Key findings

| # | Finding | Evidence |
|---|---|---|
| 1 | **Only ~23% of visitors ever view a product** | 61.3K of 270.2K users reached a product page |
| 2 | **More than half of shoppers who start checkout don't finish** | Checkout started by 15.9% of product viewers, purchase completed by 7.2% (~55% abandonment) |
| 3 | **Conversion is ~7% on every device** | Mobile 7.42%, tablet 7.27%, desktop 7.07%: the checkout problem is not device-specific |
| 4 | **Referral visitors bring ~2× more revenue per user than search or paid** | Referral $2.04 vs organic $0.99 and paid (cpc) $0.81 per user |
| 5 | **Only 3–7% of new visitors return the next week** | November cohorts returned at 5.4–6.6% in week 1; December cohorts at 2.5–3.5% |

## Recommendations

1. **Fix checkout first.** Test guest checkout and show shipping costs earlier. *Metric to watch: checkout-to-purchase rate.*
2. **Get more visitors to products.** Feature best-sellers on the homepage and landing pages. *Metric: visit-to-product-view rate.*
3. **Invest in referral partnerships.** Referral users are the most valuable per head. *Metric: referral share of revenue.*
4. **Bring back holiday shoppers.** December cohorts returned about half as often as November ones, likely one-time gift buyers (a hypothesis, not proven by this data). Test a post-purchase email. *Metric: week-1 return rate.*

---

## Approach

- **Data:** [Google Analytics 4 sample e-commerce dataset](https://developers.google.com/analytics/bigquery/web-ecommerce-demo-dataset) (`bigquery-public-data.ga4_obfuscated_sample_ecommerce`), 1 Nov 2020 – 31 Jan 2021
- **Tools:** BigQuery (SQL), Google Sheets, Looker Studio
- **SQL techniques:** CTEs, conditional aggregation (`MAX(IF(...))`), `UNION ALL` to reshape columns into rows, `UNNEST` for nested product arrays, date functions (`PARSE_DATE`, `DATE_TRUNC`, `DATE_DIFF`), and window functions (`FIRST_VALUE ... OVER`) for cohort retention

| Query | What it answers |
|---|---|
| `queries/01_overview.sql` | Total events, users and days in the dataset |
| `queries/02_event_types.sql` | Which actions users take |
| `queries/03_funnel.sql` | Users reaching each funnel step |
| `queries/04_funnel_by_device.sql` | Conversion by device |
| `queries/05_channels.sql` | Conversion and revenue per user by traffic source |
| `queries/06_retention_cohorts.sql` | Weekly cohort retention |
| `queries/07_products.sql` | Products viewed and added to cart but not bought |
| `queries/08_funnel_steps.sql` | Funnel reshaped to one row per step for charting |

## Limitations

- Google obfuscates this dataset for privacy, so some values are placeholders and totals may not reconcile perfectly.
- Traffic with source `(data deleted)` was excluded from channel conclusions.
- The funnel counts whether a user ever reached each step, not whether steps happened in order.
- Only 3 months of data; the final partial week was excluded from retention.
- Week 0 (always 100%) is hidden in the retention heatmap so the colours compare return rates.
