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