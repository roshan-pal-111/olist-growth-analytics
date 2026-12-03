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


---

## Definitions that changed (log any change to kpi definitions here)

| Date | Metric | Old definition | New definition | Why |
|------|--------|----------------|----------------|-----|