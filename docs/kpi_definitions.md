# KPI Definitions - Olist E-commerce Growth Analytics

Single source of truth for every metric. Claude and I must use these exactly.
If a definition changes, edit this file, log the change in decisions_log.md, and re-upload (replace the old version).

| Metric | Definition |
|--------|-----------|
| Analysis population | Orders with order_status = 'delivered' for revenue, delivery and review analysis. Other statuses are counted separately and not mixed in. |
| Analysis window | Jan 2017 to Aug 2018 (20 full months). Confirmed by monthly counts: 2016 has only 3 sparse months (329 orders), Sep-Oct 2018 have 20 orders and 0 delivered. |
| Order month | DATE_TRUNC('month', order_purchase_timestamp) |
| Revenue | SUM(price) from order_items for delivered orders (freight excluded). GMV = SUM(price + freight_value). Cross-check against SUM(payment_value) and explain any gap. |
| Order count | COUNT(DISTINCT order_id) |
| AOV | Revenue / distinct delivered orders |
| MoM growth | (revenue this month - revenue last month) / revenue last month |
| Customer | customer_unique_id (never customer_id) |
| Repeat customer | A customer_unique_id with 2 or more distinct delivered orders |
| Repeat rate | Repeat customers / all customers |
| Cohort month | Month of the customer's FIRST delivered order |
| Retained in month N | Customer placed at least one delivered order in (cohort month + N months). Retention % = retained customers in month N / cohort size. Flag cohorts that have not had N months of follow-up. |
| Review score per order | If an order has several reviews, keep the most recent by review_creation_date. (Confirm and log your rule.) |
| RFM reference date | Latest delivered order date in the analysis window + 1 day (30 Aug 2018), taken from clean_orders |
| Recency / Frequency / Monetary | Days since last delivered order / count of distinct delivered orders / SUM(price) |
| RFM scoring | R and M: NTILE(5) with 5 = best (lowest recency days, highest spend). F: rule-based buckets (1 order, 2 orders, 3 or more), because almost everyone ordered once and NTILE breaks down. |
| Delivery days | order_delivered_customer_date minus order_purchase_timestamp, in days |
| Delay days | order_delivered_customer_date minus order_estimated_delivery_date, in days. Late = delay greater than 0. |
| Delay buckets | On time or early (0 or less), 1-3 days late, 4-7 days late, 8 or more days late |
| RFM segments | Ordered CASE, first match wins. Champions: F 2+ and R 4-5. Loyal: F 2+ (R 1-3). New - High Value: F 1, R 4-5, M 4-5. New: F 1, R 4-5. At Risk - High Value: F 1 and ((R 3, M 4-5) or (R 2, M 5)). At Risk: F 1, R 3. Lost: all other F 1 (R 1-2). "High Value" means m_score 4 or 5, not "big spender". |
| 180-day later-day repeat rate (A/B baseline only) | Customers with a delivered order on a later date, within 180 days of their first delivered order / customers whose first order is at least 180 days before the latest purchase date in clean_orders. Does not replace Repeat rate. |
