-- 07_powerbi_exports.sql
-- Step 9a: result tables exported to data/processed/ for Power BI.
-- Run after 02_cleaning.sql, 04_cohort_retention.sql and 06_delivery_analysis.sql
-- (needs views: order_delivery, clean_orders, cohort_retention).

-- Export 1: fact_orders (one row per delivered order WITH a delivery date)
-- Source: order_delivery view (96,203 rows expected)
SELECT order_id,
       customer_unique_id,
       customer_state,
       order_month        AS order_date,    -- first day of month; Power BI date axis
       items_revenue,                       -- safe to SUM: one row per order
       review_score,                        -- NULL if no review
       delivery_days,
       estimated_days,
       delay_days,
       is_late,
       delay_bucket,
       bucket_order                         -- used to sort buckets in visuals
FROM order_delivery
ORDER BY order_id;

-- Reconciliation totals for fact_orders (save these numbers)
SELECT COUNT(*)                          AS orders,
       ROUND(SUM(items_revenue), 2)      AS revenue,
       ROUND(SUM(items_revenue) / COUNT(*), 2) AS aov,
       COUNT(*) FILTER (WHERE is_late)   AS late_orders,
       COUNT(review_score)               AS reviewed_orders,
       ROUND(AVG(review_score), 2)       AS avg_review
FROM order_delivery;


-- Export 2: cohort_retention (months 0-6, unobservable cells already removed)
SELECT cohort_month,
       month_index,
       customers,
       cohort_size,
       retention_pct,
       followup_months,
       has_6m_followup
FROM cohort_retention
ORDER BY cohort_month, month_index;

-- Export 3: repeat purchase rate by delay bucket of the FIRST order
-- Source: Piece 6 of 06_delivery_analysis.sql (same logic, same numbers)
WITH numbered AS (
    SELECT od.customer_unique_id,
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
    SELECT customer_unique_id, delay_bucket, bucket_order, total_orders
    FROM numbered
    WHERE order_seq = 1
)
SELECT delay_bucket,
       bucket_order,
       COUNT(*)                                   AS customers,
       COUNT(*) FILTER (WHERE total_orders >= 2)  AS repeat_customers,
       ROUND(100.0 * COUNT(*) FILTER (WHERE total_orders >= 2)
             / COUNT(*), 2)                       AS repeat_rate_pct
FROM first_orders
GROUP BY delay_bucket, bucket_order
ORDER BY bucket_order;

-- Export 4: state delivery table (Piece 8 of 06_delivery_analysis.sql)
-- Source: order_delivery (96,203 orders). All 27 states have 30+ orders.
WITH state_stats AS (
    SELECT customer_state,
           COUNT(*)                                  AS orders,
           COUNT(*) FILTER (WHERE is_late)           AS late_orders,
           ROUND(100.0 * COUNT(*) FILTER (WHERE is_late)
                 / COUNT(*), 2)                      AS late_pct,
           SUM(items_revenue)                        AS revenue
    FROM order_delivery
    GROUP BY customer_state
)
SELECT customer_state,
       orders,
       late_orders,
       late_pct,
       ROUND(100.0 * late_orders
             / SUM(late_orders) OVER (), 2)          AS pct_of_all_late_orders,
       ROUND(revenue, 2)                             AS revenue,
       ROUND(100.0 * revenue
             / SUM(revenue) OVER (), 2)              AS revenue_share_pct,
       RANK() OVER (ORDER BY late_pct DESC)          AS late_rank
FROM state_stats
WHERE orders >= 30                                   -- decision 44
ORDER BY late_rank;

-- Revenue of the 8 undelivered-date orders that fall in Nov 2017
SELECT co.order_month,
       COUNT(*)                     AS orders,
       ROUND(SUM(co.items_revenue), 2) AS revenue
FROM clean_orders co
JOIN orders o ON o.order_id = co.order_id
WHERE o.order_delivered_customer_date IS NULL
GROUP BY co.order_month
ORDER BY co.order_month;


-- Export 5: fact_items (one row per order item, delivered orders WITH a delivery date)
-- Checked: 109,872 rows, 96,203 orders, SUM(price) 13,179,777.95, 74 categories (decision 101)
SELECT oi.order_id,
       oi.order_item_id,
       oi.product_id,
       oi.seller_id,
       COALESCE(t.product_category_name_english,
                p.product_category_name,
                'unknown')          AS category_english,
       oi.price,
       oi.freight_value
FROM order_items oi
JOIN order_delivery od             ON od.order_id = oi.order_id
JOIN products p                    ON p.product_id = oi.product_id
LEFT JOIN category_translation t   ON t.product_category_name = p.product_category_name
ORDER BY oi.order_id, oi.order_item_id;

-- Export 6: fact_payments (one row per order x payment_type)
-- Checked: 98,380 rows, 96,203 orders, total 15,374,496.52 (decision 102)
SELECT op.order_id,
       op.payment_type,
       COUNT(*)              AS payment_rows,
       SUM(op.payment_value) AS payment_value
FROM order_payments op
JOIN order_delivery od ON od.order_id = op.order_id
GROUP BY op.order_id, op.payment_type
ORDER BY op.order_id, op.payment_type;

-- Export 7: seller_summary (one row per seller with 30+ delivered orders)
-- Same logic as KPI 6c in 03_kpi_queries.sql, without LIMIT 10.
WITH seller_rev AS (
    -- Item-level revenue per seller (clean_orders is only a filter)
    SELECT oi.seller_id,
           COUNT(DISTINCT oi.order_id) AS orders,
           ROUND(SUM(oi.price), 2)     AS revenue
    FROM order_items oi
    JOIN clean_orders co ON co.order_id = oi.order_id
    GROUP BY oi.seller_id
),
seller_orders AS (
    -- Each order counted once per seller (decision 41)
    SELECT DISTINCT oi.seller_id, oi.order_id
    FROM order_items oi
    JOIN clean_orders co ON co.order_id = oi.order_id
),
order_delay AS (
    -- Delay per order; orders with no delivery date are left out (decision 42)
    SELECT o.order_id,
           o.order_delivered_customer_date::date
         - o.order_estimated_delivery_date::date AS delay_days
    FROM orders o
    JOIN clean_orders co ON co.order_id = o.order_id
    WHERE o.order_delivered_customer_date IS NOT NULL
),
seller_quality AS (
    -- Order-level review and delay, averaged per seller
    SELECT so.seller_id,
           ROUND(AVG(co.review_score), 2)  AS avg_review,
           ROUND(AVG(d.delay_days), 2)     AS avg_delay_days,
           ROUND(100.0 * COUNT(*) FILTER (WHERE d.delay_days > 0)
                 / COUNT(d.delay_days), 2) AS late_pct
    FROM seller_orders so
    JOIN clean_orders co    ON co.order_id = so.order_id
    LEFT JOIN order_delay d ON d.order_id  = so.order_id
    GROUP BY so.seller_id
)
SELECT r.seller_id,
       LEFT(r.seller_id, 8)                   AS seller_short,  -- readable label for the table
       s.seller_state,
       r.orders,
       r.revenue,
       q.avg_review,
       q.avg_delay_days,
       q.late_pct,
       RANK() OVER (ORDER BY r.revenue DESC)  AS revenue_rank
FROM seller_rev r
JOIN seller_quality q ON q.seller_id = r.seller_id
JOIN sellers s        ON s.seller_id = r.seller_id
WHERE r.orders >= 30                           -- decisions 44, 46
ORDER BY revenue_rank;