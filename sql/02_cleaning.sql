-- 02_cleaning.sql
-- Clean views for the Olist project. Raw tables are never changed.
-- Safe to re-run (CREATE OR REPLACE VIEW).

-- =====================================================
-- VIEW 1: order_review_summary
-- One review per order (latest review wins)
-- Rule (decision 21): de-duplicate by order_id, NOT review_id,
-- because 789 review_ids are reused across different orders.
-- =====================================================

CREATE OR REPLACE VIEW order_review_summary AS
SELECT DISTINCT ON (order_id)               -- keep only the first row per order_id
       order_id,
       review_id,
       review_score
FROM order_reviews
ORDER BY order_id,                                  -- must come first: groups rows per order
         review_creation_date    DESC,              -- latest review first
         review_answer_timestamp DESC NULLS LAST,   -- tie-breaker 1: later answer wins
         review_id;                                 -- tie-breaker 2: same result every run


-- =====================================================
-- VIEW 2: order_payment_summary
-- One row per order. Rule (decision 24): SUM payments per order
-- BEFORE joining to anything else.
-- =====================================================
CREATE OR REPLACE VIEW order_payment_summary AS
SELECT order_id,
       SUM(payment_value) AS total_paid,      -- everything the customer paid (incl. freight, vouchers)
       COUNT(*)           AS payment_rows     -- how many payment rows were merged
FROM order_payments
GROUP BY order_id;

-- =====================================================
-- VIEW 3: order_revenue
-- One row per order from order_items.
-- items_revenue = SUM(price), freight excluded (kpi_definitions).
-- =====================================================
CREATE OR REPLACE VIEW order_revenue AS
SELECT order_id,
       SUM(price)         AS items_revenue,   -- Revenue per kpi_definitions
       SUM(freight_value) AS freight,         -- kept separately; GMV = items_revenue + freight
       COUNT(*)           AS item_count
FROM order_items
GROUP BY order_id;


-- =====================================================
-- VIEW 4: clean_orders
-- One row per DELIVERED order inside the analysis window
-- (Jan 2017 - Aug 2018, decision 30).
-- Delay and delivery columns are added later in Step 7.
-- =====================================================
CREATE OR REPLACE VIEW clean_orders AS
SELECT o.order_id,
       c.customer_unique_id,                     -- person (never customer_id for customer logic)
       c.customer_state,
       o.order_purchase_timestamp,
       DATE_TRUNC('month', o.order_purchase_timestamp)::date AS order_month,
       r.items_revenue,                          -- Revenue (freight excluded)
       r.freight,
       r.item_count,
       p.total_paid,
       rv.review_score                           -- NULL if the order has no review
FROM orders o
JOIN customers c                    ON c.customer_id = o.customer_id
LEFT JOIN order_revenue r           ON r.order_id    = o.order_id
LEFT JOIN order_payment_summary p   ON p.order_id    = o.order_id
LEFT JOIN order_review_summary rv   ON rv.order_id   = o.order_id
WHERE o.order_status = 'delivered'
  AND o.order_purchase_timestamp >= '2017-01-01'
  AND o.order_purchase_timestamp <  '2018-09-01';