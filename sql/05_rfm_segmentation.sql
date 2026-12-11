-- Step 6: RFM base view. One row per customer_unique_id.
-- Source: clean_orders (delivered, Jan 2017 - Aug 2018).
-- Ref date = latest delivered order date in the window + 1 day (30 Aug 2018).
-- Checked: 93,104 rows; monetary sums to 13,181,027.13;
-- R and M quintiles 18,621 x4 + 18,620; F buckets 90,315 / 2,562 / 227.


-- Drop children before parents (rfm_segments reads from rfm_base)
DROP VIEW IF EXISTS rfm_segments;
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


-- =====================================================
-- Part 3: rfm_segments view (7 segments, one row per customer)
-- Rules: the FIRST matching WHEN wins, so order is the logic.
--   Champions            f_bucket >= 2 AND r_score >= 4
--   Loyal                f_bucket >= 2 (r_score 1-3)
--   New - High Value     one-timer, r_score >= 4, m_score >= 4
--   New                  one-timer, r_score >= 4
--   At Risk - High Value one-timer, (r_score 3 AND m_score >= 4) OR (r_score 2 AND m_score 5)
--   At Risk              one-timer, r_score 3
--   Lost                 everything else (one-timer, r_score 1-2)
-- Checked: 93,104 customers, 0 null segments, revenue 13,181,027.13,
-- Champions + Loyal = 2,789 (= repeat customers)
-- =====================================================
DROP VIEW IF EXISTS rfm_segments;

CREATE VIEW rfm_segments AS
SELECT customer_unique_id,
       last_order_date,
       recency_days,
       frequency,
       monetary,
       r_score,
       f_bucket,
       m_score,
       CASE
           WHEN f_bucket >= 2 AND r_score >= 4 THEN 'Champions'
           WHEN f_bucket >= 2                  THEN 'Loyal'
           WHEN r_score >= 4 AND m_score >= 4  THEN 'New - High Value'
           WHEN r_score >= 4                   THEN 'New'
           WHEN (r_score = 3 AND m_score >= 4)
             OR (r_score = 2 AND m_score = 5)  THEN 'At Risk - High Value'
           WHEN r_score = 3                    THEN 'At Risk'
           ELSE 'Lost'
       END AS segment
FROM rfm_base;



-- Verify the view in one row
SELECT COUNT(*)                 AS customers,
       ROUND(SUM(monetary), 2)  AS total_monetary
FROM rfm_base;



-- Checked: 7 rows; customers sum to 93,104; revenue sums to 13,181,027.13; shares sum to 100%.
-- New - High Value 29.26%, Lost 27.41%, At Risk - High Value 24.07%,
-- New 9.10%, At Risk 4.66%, Loyal 3.05%, Champions 2.46%
-- Segment summary: one row per segment
SELECT segment,
       COUNT(*)                                          AS customers,
       ROUND(100.0 * COUNT(*)
             / SUM(COUNT(*)) OVER (), 2)                 AS customer_share_pct,
       ROUND(SUM(monetary), 2)                           AS revenue,
       ROUND(100.0 * SUM(monetary)
             / SUM(SUM(monetary)) OVER (), 2)            AS revenue_share_pct,
       ROUND(AVG(monetary), 2)                           AS avg_spend_per_customer,
       ROUND(AVG(recency_days), 0)                       AS avg_recency_days,
       ROUND(AVG(frequency), 2)                          AS avg_orders
FROM rfm_segments
GROUP BY segment
ORDER BY revenue DESC;


-- Checked: rfm_segments.csv has 93,105 lines (header + 93,104 customers)
SELECT customer_unique_id,
       recency_days,
       frequency,
       monetary,
       r_score,
       f_bucket,
       m_score,
       segment
FROM rfm_segments
ORDER BY customer_unique_id;