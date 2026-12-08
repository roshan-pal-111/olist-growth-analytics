-- 03_kpi_queries.sql
-- Core business KPIs for the Olist project.
-- All queries read from the clean_orders view (02_cleaning.sql):
-- delivered orders only, Jan 2017 - Aug 2018, one row per order.
-- Definitions: see docs/kpi_definitions.md

-- =====================================================
-- KPI 1: Monthly orders, revenue and AOV
-- Revenue = SUM(price), freight excluded.
-- AOV = Revenue / distinct delivered orders.
-- Checked: 20 rows; orders sum to 96,211; revenue sums to 13,181,027.13
-- =====================================================
SELECT order_month,
       COUNT(DISTINCT order_id)                                AS orders,
       ROUND(SUM(items_revenue), 2)                            AS revenue,
       ROUND(SUM(items_revenue) / COUNT(DISTINCT order_id), 2) AS aov
FROM clean_orders
GROUP BY order_month
ORDER BY order_month;


-- =====================================================
-- KPI 2: Top 10 categories by revenue
-- Uses order_items.price (item level), NOT clean_orders.items_revenue,
-- because that column is already summed per order and would be repeated per item.
-- clean_orders is joined only as a filter (delivered, in window).
-- LEFT JOIN + COALESCE keeps items with no category (decision 20).
-- Checked: all 74 categories sum to 13,181,027.13
-- =====================================================
SELECT COALESCE(t.product_category_name_english,
                p.product_category_name,
                'unknown')                       AS category,
       COUNT(DISTINCT oi.order_id)               AS orders,
       ROUND(SUM(oi.price), 2)                   AS revenue,
       ROUND(100.0 * SUM(oi.price)
             / SUM(SUM(oi.price)) OVER (), 2)    AS revenue_share_pct
FROM order_items oi
JOIN clean_orders co                ON co.order_id = oi.order_id
JOIN products p                     ON p.product_id = oi.product_id
LEFT JOIN category_translation t    ON t.product_category_name = p.product_category_name
GROUP BY 1
ORDER BY revenue DESC
LIMIT 10;


-- =====================================================
-- KPI 3: Revenue by customer state (top 10)
-- clean_orders is one row per order, so SUM(items_revenue) is safe with no join.
-- Checked: all 27 states sum to 13,181,027.13
-- =====================================================
SELECT customer_state,
       COUNT(DISTINCT order_id)                         AS orders,
       ROUND(SUM(items_revenue), 2)                     AS revenue,
       ROUND(100.0 * SUM(items_revenue)
             / SUM(SUM(items_revenue)) OVER (), 2)      AS revenue_share_pct,
       ROUND(SUM(items_revenue)
             / COUNT(DISTINCT order_id), 2)             AS aov
FROM clean_orders
GROUP BY customer_state
ORDER BY revenue DESC
LIMIT 10;

-- =====================================================
-- KPI 4: Payment method split
-- order_payments is joined to clean_orders ONLY as a filter (never to order_items).
-- Orders using 2+ payment types count under each type, so pct_of_orders can total >100%
-- (checked: 102.25%, 2,177 extra counts). pct_of_value totals 100%.
-- Payment value includes freight, so it is not comparable to revenue.
-- =====================================================
SELECT op.payment_type,
       COUNT(DISTINCT op.order_id)                       AS orders,
       ROUND(SUM(op.payment_value), 2)                   AS payment_value,
       ROUND(100.0 * COUNT(DISTINCT op.order_id)
             / (SELECT COUNT(*) FROM clean_orders), 2)   AS pct_of_orders,
       ROUND(100.0 * SUM(op.payment_value)
             / SUM(SUM(op.payment_value)) OVER (), 2)    AS pct_of_value
FROM order_payments op
JOIN clean_orders co ON co.order_id = op.order_id
GROUP BY op.payment_type
ORDER BY payment_value DESC;

-- =====================================================
-- KPI 5: Reconciliation, revenue vs GMV vs payments
-- Revenue = price only. GMV = price + freight. total_paid = what customers paid.
-- Checked: GMV 15,373,120.01 vs paid 15,375,875.44; gap 2,755.43 (about 0.018%)
-- =====================================================
SELECT ROUND(SUM(items_revenue), 2)             AS revenue,
       ROUND(SUM(freight), 2)                   AS freight,
       ROUND(SUM(items_revenue + freight), 2)   AS gmv,
       ROUND(SUM(total_paid), 2)                AS total_paid,
       ROUND(SUM(total_paid)
             - SUM(items_revenue + freight), 2) AS unexplained_gap
FROM clean_orders;

-- =====================================================
-- KPI 5b: Order-level split of the reconciliation gap
-- Tolerance 0.01 ignores rounding noise.
-- Checked: 257 overpaid (+2,889.79), 37 underpaid (-133.70)
-- =====================================================
SELECT COUNT(*) FILTER (WHERE total_paid - (items_revenue + freight) >  0.01) AS overpaid_orders,
       COUNT(*) FILTER (WHERE total_paid - (items_revenue + freight) < -0.01) AS underpaid_orders,
       ROUND(SUM(total_paid - (items_revenue + freight))
             FILTER (WHERE total_paid - (items_revenue + freight) >  0.01), 2) AS sum_overpaid,
       ROUND(SUM(total_paid - (items_revenue + freight))
             FILTER (WHERE total_paid - (items_revenue + freight) < -0.01), 2) AS sum_underpaid
FROM clean_orders;


-- =====================================================
-- KPI 6a: Top 10 sellers by revenue
-- Uses order_items.price (item level), NOT clean_orders.items_revenue,
-- because an order can contain items from several sellers (decision 40).
-- clean_orders is joined only as a filter (delivered, in window).
-- Checked: 2,945 sellers sum to 13,181,027.13 (see 6b)
-- Top seller = 226,987.93 (1.72% of revenue); top 10 about 13.3%
-- =====================================================
SELECT oi.seller_id,
       s.seller_state,
       COUNT(DISTINCT oi.order_id)               AS orders,
       COUNT(*)                                  AS items_sold,
       ROUND(SUM(oi.price), 2)                   AS revenue,
       ROUND(100.0 * SUM(oi.price)
             / SUM(SUM(oi.price)) OVER (), 2)    AS revenue_share_pct
FROM order_items oi
JOIN clean_orders co ON co.order_id = oi.order_id
JOIN sellers s       ON s.seller_id = oi.seller_id
GROUP BY oi.seller_id, s.seller_state
ORDER BY revenue DESC
LIMIT 10;

-- =====================================================
-- KPI 6b: Reconciliation, seller revenue vs company revenue
-- Checked: 2,945 sellers, total 13,181,027.13 = clean_orders revenue
-- =====================================================
WITH seller_rev AS (
    SELECT oi.seller_id, SUM(oi.price) AS revenue
    FROM order_items oi
    JOIN clean_orders co ON co.order_id = oi.order_id
    GROUP BY oi.seller_id
)
SELECT COUNT(*)               AS sellers,
       ROUND(SUM(revenue), 2) AS total_revenue
FROM seller_rev;

-- =====================================================
-- KPI 6c: Seller summary, one row per seller, ranked by revenue
-- Revenue is item level; review and delay are order level.
-- Separate CTEs, joined at seller level only (decision 45).
-- Only sellers with 30+ delivered orders are ranked (decisions 44, 46).
-- Multi-seller orders share the review and delay (decision 41).
-- Orders with no delivery date are left out of delay only (decision 42).
-- Late = delay > 0; late_pct shown next to avg_delay_days (decision 43).
-- Checked: top 10 matches 6a; e.g. 4a3c...: 1,772 orders, 3.85, -9.53, 9.71%
-- =====================================================
WITH seller_rev AS (
    SELECT oi.seller_id,
           COUNT(DISTINCT oi.order_id) AS orders,
           ROUND(SUM(oi.price), 2)     AS revenue
    FROM order_items oi
    JOIN clean_orders co ON co.order_id = oi.order_id
    GROUP BY oi.seller_id
),
seller_orders AS (
    SELECT DISTINCT oi.seller_id, oi.order_id
    FROM order_items oi
    JOIN clean_orders co ON co.order_id = oi.order_id
),
order_delay AS (
    SELECT o.order_id,
           o.order_delivered_customer_date::date
         - o.order_estimated_delivery_date::date AS delay_days
    FROM orders o
    JOIN clean_orders co ON co.order_id = o.order_id
    WHERE o.order_delivered_customer_date IS NOT NULL
),
seller_quality AS (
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
SELECT r.seller_id, s.seller_state, r.orders, r.revenue,
       q.avg_review, q.avg_delay_days, q.late_pct,
       RANK() OVER (ORDER BY r.revenue DESC) AS revenue_rank
FROM seller_rev r
JOIN seller_quality q ON q.seller_id = r.seller_id
JOIN sellers s        ON s.seller_id = r.seller_id
WHERE r.orders >= 30
ORDER BY revenue_rank
LIMIT 10;

-- =====================================================
-- KPI 6d: Coverage of the 30-order rule
-- Checked: 625 of 2,945 sellers have 30+ orders and bring 77.16% of revenue
-- =====================================================
WITH seller_rev AS (
    SELECT oi.seller_id,
           COUNT(DISTINCT oi.order_id) AS orders,
           SUM(oi.price)               AS revenue
    FROM order_items oi
    JOIN clean_orders co ON co.order_id = oi.order_id
    GROUP BY oi.seller_id
)
SELECT COUNT(*) FILTER (WHERE orders >= 30)                AS sellers_30_plus,
       ROUND(100.0 * SUM(revenue) FILTER (WHERE orders >= 30)
             / SUM(revenue), 2)                            AS pct_revenue_from_30_plus
FROM seller_rev;

-- =====================================================
-- KPI 6e: Delivered orders in the window with no delivery date
-- Checked: 8 orders (decisions 15, 42)
-- =====================================================
SELECT COUNT(*) AS orders_without_delivery_date
FROM clean_orders co
JOIN orders o ON o.order_id = co.order_id
WHERE o.order_delivered_customer_date IS NULL;


-- KPI 7: Monthly revenue, MoM growth, running total
-- Source: clean_orders (one row per order, no joins). LAG is safe: all 20 months present (decision 47).
-- Checked: 20 rows; last running_total = 13,181,027.13 = KPI 1 total.
-- Nov 2017 peak 987,765.37 (+52.4%); Dec 2017 -26.5%; 2018 flat (+0.4% May, -3.4% Aug).
-- Monthly revenue, MoM growth and running total (delivered, Jan 2017 - Aug 2018).
-- Source: clean_orders (one row per order, so SUM is safe with no joins).
WITH monthly AS (
    SELECT order_month,
           SUM(items_revenue) AS revenue
    FROM clean_orders
    GROUP BY order_month
),
with_prev AS (
    SELECT order_month,
           revenue,
           LAG(revenue) OVER (ORDER BY order_month) AS prev_revenue   -- NULL for the first month
    FROM monthly
)
SELECT order_month,
       ROUND(revenue, 2)      AS revenue,
       ROUND(prev_revenue, 2) AS prev_revenue,
       ROUND(100.0 * (revenue - prev_revenue)
             / NULLIF(prev_revenue, 0), 1) AS mom_growth_pct,
       ROUND(SUM(revenue) OVER (ORDER BY order_month
                                ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW), 2) AS running_total
FROM with_prev
ORDER BY order_month;


-- KPI 8: Top seller per category (RANK, PARTITION BY category)
-- Item-level price; clean_orders as filter only (decision 40).
-- Checked: 74 rows = 74 categories, no ties at rank 1.
-- health_beauty top seller 6.4% of category (79,144.90 of 1,229,557.50);
-- cool_stuff and garden_tools 21.9%; watches_gifts 17.1%.

-- KPI 8: Top seller per category (RANK)
-- Revenue at ITEM level (order_items.price). clean_orders is only a filter
-- (delivered, in window), same pattern as KPI 2 and KPI 6a (decision 40).
WITH category_seller_rev AS (
    -- Step 1: one row per (category, seller)
    SELECT COALESCE(t.product_category_name_english,
                    p.product_category_name,
                    'unknown')            AS category,      -- decision 20
           oi.seller_id,
           COUNT(DISTINCT oi.order_id)    AS orders,
           SUM(oi.price)                  AS revenue
    FROM order_items oi
    JOIN clean_orders co              ON co.order_id   = oi.order_id
    JOIN products p                   ON p.product_id  = oi.product_id
    LEFT JOIN category_translation t  ON t.product_category_name = p.product_category_name
    GROUP BY 1, oi.seller_id
),
ranked AS (
    -- Step 2: rank sellers inside each category
    SELECT category,
           seller_id,
           orders,
           revenue,
           RANK() OVER (PARTITION BY category
                        ORDER BY revenue DESC)       AS revenue_rank,
           SUM(revenue) OVER (PARTITION BY category) AS category_revenue
    FROM category_seller_rev
)
-- Step 3: keep only rank 1 (filter must be outside the CTE that creates the rank)
SELECT r.category,
       r.seller_id,
       s.seller_state,
       r.orders,
       ROUND(r.revenue, 2)                                   AS seller_revenue,
       ROUND(r.category_revenue, 2)                          AS category_revenue,
       ROUND(100.0 * r.revenue / r.category_revenue, 1)      AS share_of_category_pct
FROM ranked r
JOIN sellers s ON s.seller_id = r.seller_id
WHERE r.revenue_rank = 1
ORDER BY r.category_revenue DESC;