-- 05_rfm_segmentation.sql
-- Step 6: RFM base view. One row per customer_unique_id.
-- Source: clean_orders (delivered, Jan 2017 - Aug 2018).
-- Ref date = latest delivered order date in the window + 1 day (30 Aug 2018).
-- Checked: 93,104 rows; monetary sums to 13,181,027.13;
-- R and M quintiles 18,621 x4 + 18,620; F buckets 90,315 / 2,562 / 227.

DROP VIEW IF EXISTS rfm_base;

CREATE VIEW rfm_base AS
WITH ref AS (
    SELECT MAX(order_purchase_timestamp)::date + 1 AS ref_date
    FROM clean_orders
),
customer_rfm AS (
    SELECT customer_unique_id,
           MAX(order_purchase_timestamp)::date AS last_order_date,
           COUNT(DISTINCT order_id)            AS frequency,
           SUM(items_revenue)                  AS monetary
    FROM clean_orders
    GROUP BY customer_unique_id
),
rfm AS (
    SELECT c.customer_unique_id,
           c.last_order_date,
           (r.ref_date - c.last_order_date) AS recency_days,
           c.frequency,
           c.monetary
    FROM customer_rfm c
    CROSS JOIN ref r
)
SELECT customer_unique_id,
       last_order_date,
       recency_days,
       frequency,
       monetary,
       NTILE(5) OVER (ORDER BY recency_days DESC, customer_unique_id) AS r_score,  -- 5 = most recent
       CASE WHEN frequency = 1 THEN 1
            WHEN frequency = 2 THEN 2
            ELSE 3 END                                                 AS f_bucket, -- 1, 2, 3+ orders
       NTILE(5) OVER (ORDER BY monetary, customer_unique_id)           AS m_score   -- 5 = biggest spend
FROM rfm;

-- Verify the view in one row
SELECT COUNT(*)                 AS customers,
       ROUND(SUM(monetary), 2)  AS total_monetary
FROM rfm_base;