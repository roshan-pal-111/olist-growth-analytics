-- 06_delivery_analysis.sql
-- Step 7: delivery impact analysis. Population: delivered orders with a
-- delivery date, Jan 2017 - Aug 2018 (96,203 orders; decisions 15, 42).



-- Piece 5: reusable delivery view, one row per delivered order WITH a delivery date
-- Source: clean_orders (delivered, Jan 2017 - Aug 2018) joined 1:1 to orders.
-- Expected: 96,203 rows (96,211 minus the 8 with no delivery date, decisions 15, 42)
CREATE OR REPLACE VIEW order_delivery AS
SELECT co.order_id,
       co.customer_unique_id,
       co.customer_state,
       co.order_month,
       co.items_revenue,                      -- safe: one row per order
       co.review_score,                       -- NULL if the order has no review
       o.order_delivered_customer_date::date
         - co.order_purchase_timestamp::date     AS delivery_days,
       o.order_estimated_delivery_date::date
         - co.order_purchase_timestamp::date     AS estimated_days,
       o.order_delivered_customer_date::date
         - o.order_estimated_delivery_date::date AS delay_days,
       (o.order_delivered_customer_date::date
         > o.order_estimated_delivery_date::date) AS is_late,
       CASE WHEN o.order_delivered_customer_date::date
                 - o.order_estimated_delivery_date::date <= 0 THEN 'On time or early'
            WHEN o.order_delivered_customer_date::date
                 - o.order_estimated_delivery_date::date <= 3 THEN '1-3 days late'
            WHEN o.order_delivered_customer_date::date
                 - o.order_estimated_delivery_date::date <= 7 THEN '4-7 days late'
            ELSE '8+ days late' END              AS delay_bucket,
       CASE WHEN o.order_delivered_customer_date::date
                 - o.order_estimated_delivery_date::date <= 0 THEN 1
            WHEN o.order_delivered_customer_date::date
                 - o.order_estimated_delivery_date::date <= 3 THEN 2
            WHEN o.order_delivered_customer_date::date
                 - o.order_estimated_delivery_date::date <= 7 THEN 3
            ELSE 4 END                           AS bucket_order   -- for sorting in Power BI
FROM clean_orders co
JOIN orders o ON o.order_id = co.order_id
WHERE o.order_delivered_customer_date IS NOT NULL;

-- Verify in one row
SELECT COUNT(*)                          AS rows_in_view,
       COUNT(DISTINCT order_id)          AS distinct_orders,
       COUNT(*) FILTER (WHERE is_late)   AS late_orders,
       COUNT(review_score)               AS reviewed_orders
FROM order_delivery;

-- Piece 2: sanity check on the whole population
-- Source: clean_orders joined 1:1 to orders for the date columns
WITH timings AS (
    SELECT co.order_id,
           o.order_delivered_customer_date::date
             - co.order_purchase_timestamp::date     AS delivery_days,
           o.order_estimated_delivery_date::date
             - co.order_purchase_timestamp::date     AS estimated_days,
           o.order_delivered_customer_date::date
             - o.order_estimated_delivery_date::date AS delay_days
    FROM clean_orders co
    JOIN orders o ON o.order_id = co.order_id
    WHERE o.order_delivered_customer_date IS NOT NULL
)
SELECT COUNT(*)                                       AS orders,
       MIN(delivery_days)                             AS min_delivery_days,
       MAX(delivery_days)                             AS max_delivery_days,
       ROUND(AVG(delivery_days), 1)                   AS avg_delivery_days,
       ROUND(AVG(estimated_days), 1)                  AS avg_estimated_days,
       MIN(delay_days)                                AS min_delay,
       MAX(delay_days)                                AS max_delay,
       COUNT(*) FILTER (WHERE delivery_days < 0)      AS negative_delivery_days,
       COUNT(*) FILTER (WHERE delay_days > 0)         AS late_orders,
       ROUND(100.0 * COUNT(*) FILTER (WHERE delay_days > 0)
             / COUNT(*), 2)                           AS late_pct
FROM timings;

-- Piece 3: delay buckets and order counts
-- Buckets follow kpi_definitions: <=0, 1-3, 4-7, 8+ days late
WITH timings AS (
    SELECT co.order_id,
           o.order_delivered_customer_date::date
             - o.order_estimated_delivery_date::date AS delay_days
    FROM clean_orders co
    JOIN orders o ON o.order_id = co.order_id
    WHERE o.order_delivered_customer_date IS NOT NULL      -- decisions 15, 42
),
bucketed AS (
    SELECT order_id,
           delay_days,
           CASE WHEN delay_days <= 0 THEN 'On time or early'
                WHEN delay_days <= 3 THEN '1-3 days late'
                WHEN delay_days <= 7 THEN '4-7 days late'
                ELSE '8+ days late' END AS delay_bucket
    FROM timings
)
SELECT delay_bucket,
       COUNT(*)                                   AS orders,
       ROUND(100.0 * COUNT(*)
             / SUM(COUNT(*)) OVER (), 2)          AS pct_of_orders
FROM bucketed
GROUP BY delay_bucket
ORDER BY MIN(delay_days);        -- sorts buckets from earliest to latest, not alphabetically


-- Piece 4: review score by delay bucket
-- Source: clean_orders (one review per order already, decision 22; NULL if no review)
-- Double-counting check: clean_orders has one row per order, and orders is a 1:1 join.
WITH timings AS (
    SELECT co.order_id,
           co.review_score,
           o.order_delivered_customer_date::date
             - o.order_estimated_delivery_date::date AS delay_days
    FROM clean_orders co
    JOIN orders o ON o.order_id = co.order_id
    WHERE o.order_delivered_customer_date IS NOT NULL      -- decisions 15, 42
),
bucketed AS (
    SELECT order_id,
           review_score,
           delay_days,
           CASE WHEN delay_days <= 0 THEN 'On time or early'
                WHEN delay_days <= 3 THEN '1-3 days late'
                WHEN delay_days <= 7 THEN '4-7 days late'
                ELSE '8+ days late' END AS delay_bucket
    FROM timings
)
SELECT delay_bucket,
       COUNT(*)                                           AS orders,
       COUNT(review_score)                                AS reviewed_orders,   -- COUNT(col) skips NULLs
       ROUND(AVG(review_score), 2)                        AS avg_review,
       ROUND(100.0 * COUNT(*) FILTER (WHERE review_score <= 2)
             / COUNT(review_score), 2)                    AS pct_1_2_star
FROM bucketed
GROUP BY delay_bucket
ORDER BY MIN(delay_days);


-- Piece 6: repeat purchase rate by the delay bucket of the customer's FIRST order
WITH numbered AS (
    SELECT od.customer_unique_id,
           od.order_id,
           od.delay_bucket,
           od.bucket_order,
           ROW_NUMBER() OVER (PARTITION BY od.customer_unique_id
                              ORDER BY co.order_purchase_timestamp,
                                       od.order_id)               AS order_seq,
           COUNT(*)     OVER (PARTITION BY od.customer_unique_id) AS total_orders
    FROM order_delivery od
    JOIN clean_orders co ON co.order_id = od.order_id
),
first_orders AS (
    SELECT customer_unique_id,
           delay_bucket,
           bucket_order,
           total_orders
    FROM numbered
    WHERE order_seq = 1
)
SELECT delay_bucket,
       COUNT(*)                                        AS customers,
       COUNT(*) FILTER (WHERE total_orders >= 2)       AS repeat_customers,
       ROUND(100.0 * COUNT(*) FILTER (WHERE total_orders >= 2)
             / COUNT(*), 2)                            AS repeat_rate_pct
FROM first_orders
GROUP BY delay_bucket, bucket_order
ORDER BY bucket_order;

-- Piece 7: late % and average delay by customer state
-- Source: order_delivery (one row per delivered order with a delivery date)
WITH state_stats AS (
    SELECT customer_state,
           COUNT(*)                                        AS orders,
           COUNT(*) FILTER (WHERE is_late)                 AS late_orders,
           ROUND(100.0 * COUNT(*) FILTER (WHERE is_late)
                 / COUNT(*), 2)                            AS late_pct,
           ROUND(AVG(delay_days), 2)                       AS avg_delay_days,
           ROUND(AVG(delay_days) FILTER (WHERE is_late), 2) AS avg_days_late_if_late,
           ROUND(SUM(items_revenue), 2)                    AS revenue,
           ROUND(100.0 * SUM(items_revenue)
                 / SUM(SUM(items_revenue)) OVER (), 2)     AS revenue_share_pct
    FROM order_delivery
    GROUP BY customer_state
)
SELECT customer_state, orders, late_orders, late_pct,
       avg_delay_days, avg_days_late_if_late,
       revenue, revenue_share_pct,
       RANK() OVER (ORDER BY late_pct DESC) AS late_rank
FROM state_stats
ORDER BY late_pct DESC;


-- Piece 8: states ranked by late %, with share of all late orders (min 30 orders, decision 44)
WITH state_stats AS (
    SELECT customer_state,
           COUNT(*)                                         AS orders,
           COUNT(*) FILTER (WHERE is_late)                  AS late_orders,
           ROUND(100.0 * COUNT(*) FILTER (WHERE is_late)
                 / COUNT(*), 2)                             AS late_pct,
           SUM(items_revenue)                               AS revenue
    FROM order_delivery
    GROUP BY customer_state
)
SELECT customer_state,
       orders,
       late_orders,
       late_pct,
       ROUND(100.0 * late_orders
             / SUM(late_orders) OVER (), 2)                 AS pct_of_all_late_orders,
       ROUND(100.0 * revenue
             / SUM(revenue) OVER (), 2)                     AS revenue_share_pct,
       RANK() OVER (ORDER BY late_pct DESC)                 AS late_rank
FROM state_stats
WHERE orders >= 30                    -- minimum-order rule
ORDER BY late_rank;