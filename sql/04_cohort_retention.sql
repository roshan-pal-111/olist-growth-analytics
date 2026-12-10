-- 04_cohort_retention.sql
-- Step 5: order sequence, repeat rate, cohort sizes, cohort_retention view, average curve.
-- Run order: Piece 4b (creates the view) must run before Piece 5.




-- Piece 2: order sequence per customer
-- Source: clean_orders (one row per delivered order, Jan 2017 - Aug 2018)
SELECT customer_unique_id,
       order_id,
       order_purchase_timestamp,
       ROW_NUMBER() OVER (PARTITION BY customer_unique_id     -- one list per person, not per customer_id
                          ORDER BY order_purchase_timestamp,  -- earliest order = 1
                                   order_id)                  -- tie-breaker for same-time orders
           AS order_seq
FROM clean_orders
ORDER BY customer_unique_id, order_seq
LIMIT 20;

-- Piece 3: repeat customers and repeat rate
-- Source: clean_orders (delivered orders, Jan 2017 - Aug 2018)
WITH customer_orders AS (
    -- Step 1: one row per customer with their number of delivered orders
    SELECT customer_unique_id,
           COUNT(DISTINCT order_id) AS orders          -- distinct orders, not rows
    FROM clean_orders
    GROUP BY customer_unique_id
)
-- Step 2: count customers by type
SELECT COUNT(*)                                    AS total_customers,
       COUNT(*) FILTER (WHERE orders >= 2)         AS repeat_customers,
       ROUND(100.0 * COUNT(*) FILTER (WHERE orders >= 2)
             / COUNT(*), 2)                        AS repeat_rate_pct
FROM customer_orders;

-- =====================================================
-- Piece 4a: cohort sizes (plain query, not a view)
-- Source: clean_orders. order_month = first day of the purchase month.
-- Checked: 20 cohorts, total 93,104 customers
-- =====================================================
WITH first_month AS (
    SELECT customer_unique_id,
           MIN(order_month) AS cohort_month      -- earliest month = first purchase
    FROM clean_orders
    GROUP BY customer_unique_id
)
SELECT cohort_month,
       COUNT(*)                                   AS new_customers,
       SUM(COUNT(*)) OVER (ORDER BY cohort_month) AS running_customers
FROM first_month
GROUP BY cohort_month
ORDER BY cohort_month;


-- =====================================================
-- Piece 4b: cohort_retention VIEW (months 0-6, with follow-up flags)
-- One row per cohort x month_index (0-6); cells that cannot be observed yet are removed.
-- Checked: 119 rows; month 0 = cohort size; no zero cells
-- =====================================================
DROP VIEW IF EXISTS cohort_retention;

CREATE VIEW cohort_retention AS
WITH first_month AS (
    SELECT customer_unique_id, MIN(order_month) AS cohort_month
    FROM clean_orders
    GROUP BY customer_unique_id
),
activity AS (
    SELECT co.customer_unique_id,
           f.cohort_month,
           (EXTRACT(YEAR  FROM co.order_month) - EXTRACT(YEAR  FROM f.cohort_month)) * 12
         + (EXTRACT(MONTH FROM co.order_month) - EXTRACT(MONTH FROM f.cohort_month))
               AS month_index
    FROM clean_orders co
    JOIN first_month f ON f.customer_unique_id = co.customer_unique_id
),
counts AS (
    SELECT cohort_month,
           month_index::int                   AS month_index,
           COUNT(DISTINCT customer_unique_id) AS customers
    FROM activity
    GROUP BY cohort_month, month_index
),
cohorts AS (
    SELECT cohort_month, COUNT(*) AS cohort_size
    FROM first_month
    GROUP BY cohort_month
),
last_data AS (
    SELECT MAX(order_month) AS last_month FROM clean_orders
),
grid AS (
    SELECT c.cohort_month,
           c.cohort_size,
           m.month_index,
           ((EXTRACT(YEAR  FROM l.last_month) - EXTRACT(YEAR  FROM c.cohort_month)) * 12
          + (EXTRACT(MONTH FROM l.last_month) - EXTRACT(MONTH FROM c.cohort_month)))::int
               AS followup_months
    FROM cohorts c
    CROSS JOIN last_data l
    CROSS JOIN generate_series(0, 6) AS m(month_index)
)
SELECT g.cohort_month,
       g.month_index,
       COALESCE(cn.customers, 0)                                   AS customers,
       g.cohort_size,
       ROUND(100.0 * COALESCE(cn.customers, 0) / g.cohort_size, 2) AS retention_pct,
       g.followup_months,
       (g.followup_months >= 6)                                    AS has_6m_followup
FROM grid g
LEFT JOIN counts cn
       ON cn.cohort_month = g.cohort_month
      AND cn.month_index  = g.month_index
WHERE g.month_index <= g.followup_months
ORDER BY g.cohort_month, g.month_index;


-- =====================================================
-- Piece 5: weighted average retention curve (mature cohorts only)
-- Checked: base 55,267 on every row; M1 0.48% ... M6 0.23%
-- =====================================================
SELECT month_index,
       SUM(customers)   AS retained_customers,
       SUM(cohort_size) AS customers_in_base,
       ROUND(100.0 * SUM(customers) / SUM(cohort_size), 2) AS avg_retention_pct
FROM cohort_retention
WHERE has_6m_followup
GROUP BY month_index
ORDER BY month_index;