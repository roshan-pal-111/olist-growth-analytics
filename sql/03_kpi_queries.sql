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