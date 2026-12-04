# Decisions Log - Olist E-commerce Growth Analytics

Add one row for every data issue, finding or decision. Include the number of rows affected
and the reason. In interviews you must be able to explain each row.
Update at the end of every session and re-upload (replace the old version).

| # | Date | Table / area | Issue or question | Rows affected | Decision | Why |
|---|------|--------------|-------------------|---------------|----------|-----|
| 1 | 30 Nov | Setup | Git global identity belonged to another account | n/a | Set name and email to my own | Commits must link to my GitHub profile |
| 2 | 30 Nov | Setup | Kaggle zip unpacked CSVs into data/raw/archive/ | 9 files | Moved all 9 CSVs up into data/raw/, removed archive | Loader script reads from data/raw/ |
| 3 | 1 Dec | products | Category name and 3 other columns are null together | 610 | Keep rows. Use LEFT JOIN + COALESCE for category names later | Dropping them would remove products and revenue |
| 4 | 1 Dec | orders | Delivery date null for some orders | 2,965 | No action yet. Check against order_status in the cleaning audit | Probably undelivered orders, to be confirmed |
| 5 | 1 Dec | products | Column names contain the typo `lenght` | n/a | Keep the original spelling in the schema | Loader must match the CSV headers |
| 6	| 2 Dec	| customers  sellers, geolocation |	Zip prefixes stored as INTEGER, so leading zeros are lost (01151 becomes 1151)|	n/a	|Keep INTEGER |	Consistent across tables so joins still work |
| 7 | 2 Dec |	order_reviews |	review_id may not be unique; some orders have several reviews |	not checked yet	| Created table with no PK. Test uniqueness after  |	Guide says verify before assuming; a PK could break the load |
| 8	| 2 Dec	| products	Weight and size columns may hold decimals |	n/a |	NUMERIC(10,2) for measurements, INTEGER for  |	Avoids load failures on decimal  |
| 9 | 2 Dec |	order_items, order_payments| Both have composite primary keys |	n/a|	PK (order_id, order_item_id) and (order_id, payment_sequential) |	One order has many items and many payments|
| 10 |	2 Dec |	geolocation	| Many rows per zip prefix, no unique column |	n/a |	No PK, no FKs |	Not needed for core analysis|
| 11 | 3 Dec | load_data.py | Load method and re-runs | all 9 tables | Append into my own schema, TRUNCATE first | Keeps my keys and types; re-runs don't duplicate rows |
| 12 | 3 Dec | all tables | Foreign keys on load | 0 orphan rows | None needed | Every child key found its parent |
| 13 | 3 Dec | customers | customer_unique_id repeats across customer_id | 99,441 customer_ids vs 96,096 people | Use customer_unique_id for all customer logic | customer_id is per order; using it would hide repeat buyers |
| 14 | 3 Dec | orders | Status mix: 96,478 delivered, 2,963 other (shipped 1,107; canceled 625; unavailable 609; invoiced 314; processing 301; created 5; approved 2) | 2,963 non-delivered | Keep all rows in the table; filter order_status = 'delivered' in analysis views | Analysis population per kpi_definitions; other statuses counted separately |
| 15 | 3 Dec | orders | Status delivered but no order_delivered_customer_date | 8 | Keep for revenue; exclude from delivery and delay analysis (filter order_delivered_customer_date IS NOT NULL there) | Revenue needs no delivery date; delay needs one |
| 16 | 3 Dec | orders | Status canceled but has a delivery date | 6 | No action; already excluded by order_status = 'delivered' | Contradictory rows, but outside the analysis population |
| 17 | 3 Dec | orders | 2,965 null delivery dates explained by status | 2,965 | Closes decision 4: 2,957 are non-delivered orders, 8 are delivered | Nulls are expected for orders that never arrived |
| 18 | 3 Dec | orders | The 8 delivered orders with no delivery date: 7 have a carrier date, 1 has none (2d858f45...); all 8 have an estimated delivery date; 5 of 8 purchased Jun-Jul 2018 | 8 | Confirms #15: keep for revenue, exclude from delivery analysis | Looks like a missing delivery record, not a cancelled order (interpretation, not proven) |
| 19 | 4 Dec | ER diagram | products to category_translation is drawn as a Ref but has no FK in the database | n/a | Keep the Ref in the diagram, add a Note on products and a README line | Diagram shows the real join path without claiming a constraint exists |
| 20 | 4 Dec | order_items, products, category_translation | INNER JOIN to category_translation loses items: 112,650 total vs 111,023 matched. Split: 1,603 items on products with no category name, 24 items in 2 categories missing from translation (portateis_cozinha_e_preparadores_de_alimentos 15, pc_gamer 9) | 1,627 items | Use LEFT JOIN + COALESCE(english, portuguese, 'unknown') for category names | INNER JOIN would drop 1.44% of items; keeps category totals reconcilable to total revenue |
| 21 | 4 Dec | order_reviews | review_id is not unique: 99,224 rows, 98,410 distinct review_id, 98,673 distinct order_id. 789 review_ids repeat, all across different orders. Reviews per order: 98,126 have 1, 543 have 2, 4 have 3. 768 orders have no review | 814 extra rows by review_id; 547 orders with multiple reviews; 768 orders without a review | No PK on order_reviews. One review per order via a view, de-duplicated by order_id. LEFT JOIN from orders to the view | De-duplicating by review_id would delete reviews of other orders; joining raw reviews would duplicate 547 orders |
| 22 | 4 Dec | order_review_summary (view) | One review per order needed. 156 orders have 2+ reviews tied on the latest review_creation_date. View verified: 98,673 rows = 98,673 distinct orders; LEFT JOIN from orders stays at 99,441 | 547 orders with multiple reviews; 156 tied | DISTINCT ON (order_id), ordered by review_creation_date DESC, review_answer_timestamp DESC NULLS LAST, review_id | Matches kpi_definitions rule; tie-breakers make the pick repeatable |
| 23 | 4 Dec | order_review_summary (view) | Of the 156 orders tied on latest review_creation_date, 31 have different review scores, 125 agree | 31 orders (about 0.03% of 98,673 reviewed orders) | Accept the tie-breaker (later review_answer_timestamp, then review_id) | Tie-breaker can alter at most 31 scores; negligible effect on averages and the t-test |
---

## Definitions that changed (log any change to kpi definitions here)

| Date | Metric | Old definition | New definition | Why |
|------|--------|----------------|----------------|-----|