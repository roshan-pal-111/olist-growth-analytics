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

-- Piece 4: cohort month per customer
-- Source: clean_orders. order_month = first day of the purchase month.
WITH first_month AS (
    SELECT customer_unique_id,
           MIN(order_month) AS cohort_month      -- earliest month = first purchase
    FROM clean_orders
    GROUP BY customer_unique_id
)
-- Cohort sizes: how many new customers per month?
SELECT cohort_month,
       COUNT(*)                                   AS new_customers,
       SUM(COUNT(*)) OVER (ORDER BY cohort_month) AS running_customers
FROM first_month
GROUP BY cohort_month
ORDER BY cohort_month;