
# Results Summary - Olist E-commerce Growth Analytics

Key numbers found so far. Update at the end of each week.
Population: delivered orders, Jan 2017 - Aug 2018 (clean_orders view).

| Metric | Value | Source | Date |
|--------|-------|--------|------|
| Delivered orders | 96,211 | clean_orders | 5 Dec |
| Distinct customers | 93,104 | clean_orders | 5 Dec |
| Revenue (price only) | 13,181,027.13 | clean_orders | 5 Dec |
| AOV | about 137.00 | revenue / orders | 5 Dec |
| Orders with no review | 643 | clean_orders | 5 Dec |
| Freight | 2,192,092.88 | clean_orders | 5 Dec |
| GMV (revenue + freight) | 15,373,120.01 | clean_orders | 5 Dec |
| Total paid by customers | 15,375,875.44 | clean_orders | 5 Dec |
| Gap: paid minus GMV | 2,755.43 (about 0.018%) | KPI 5 | 5 Dec |
| Orders where paid differs from price + freight by more than 0.01 | 294 (about 0.31%) | KPI 5b | 5 Dec |
| Top 3 states share of revenue (SP, RJ, MG) | 63.40% | KPI 3 | 5 Dec |
| Top 10 categories share of revenue | about 62.5% | KPI 2 | 5 Dec |
| Card + boleto share of payment value | about 96% | KPI 4 | 5 Dec |
| Sellers with delivered sales in the window | 2,945 (of 3,095 in the table) | KPI 6b | 6 Dec |
| Top seller revenue and share | 226,987.93 (1.72%) | KPI 6a | 6 Dec |
| Top 10 sellers share of revenue | about 13.3% | KPI 6a | 6 Dec |
| Multi-seller orders | 1,272 (about 1.3% of 96,211) | decision 41 | 6 Dec |
| Sellers with 30+ delivered orders | 625 (77.16% of revenue) | KPI 6d | 6 Dec |
| Delivered orders in the window with no delivery date | 8 | KPI 6e | 6 Dec |
| Peak month | Nov 2017, 987,765.37 (+52.4% MoM) | KPI 7 | 8 Dec |
| Revenue trend 2018 | Flat: 826k to 978k a month; Jun-Aug 856k, 868k, 839k | KPI 7 | 8 Dec |
| Top seller share of category (range in top 10 categories) | 4.8% (housewares) to 21.9% (cool_stuff, garden_tools) | KPI 8 | 8 Dec |
| Total customers (distinct customer_unique_id) | 93,104 | KPI Piece 3 | 9 Dec |
| Repeat customers (2+ delivered orders) | 2,789 | KPI Piece 3 | 9 Dec |
| Repeat rate (customers) | 3.00% | KPI Piece 3 | 9 Dec |
| Repeat orders (order_seq 2 or higher) | 3,107 (3.2% of 96,211 orders) | Piece 2 | 9 Dec |
| Customers with 6+ delivered orders | 25 | Piece 2 | 9 Dec |
| Maximum orders by one customer | 15 | Piece 2 | 9 Dec |
| Largest cohort | Nov 2017, 7,061 new customers | Piece 4 | 9 Dec |
| Smallest cohort | Jan 2017, 718 new customers | Piece 4 | 9 Dec |
| Cohort sizes in 2018 | about 5,900 to 6,800 a month (Jan-Aug) | Piece 4 | 9 Dec |
| Sum of all 20 cohorts | 93,104 (equals distinct customers) | Piece 4 | 9 Dec |
| Cohort retention grid (months 0-6) | 119 rows (20 cohorts, unobservable cells removed) | cohort_retention view | 10 Dec |
| Mature cohorts (6+ months follow-up) | 14 (Jan 2017 - Feb 2018), base 55,267 customers | cohort_retention | 10 Dec |
| Avg retention, month 1 | 0.48% (264 of 55,267) | Avg curve query | 10 Dec |
| Avg retention, month 2 | 0.36% (200) | Avg curve query | 10 Dec |
| Avg retention, month 3 | 0.26% (144) | Avg curve query | 10 Dec |
| Avg retention, month 4 | 0.29% (159) | Avg curve query | 10 Dec |
| Avg retention, month 5 | 0.24% (132) | Avg curve query | 10 Dec |
| Avg retention, month 6 | 0.23% (128) | Avg curve query | 10 Dec |
| Best single month-1 cell | 0.72% (Oct 2017 cohort) | cohort_retention | 10 Dec |
| Lowest single month-1 cell | 0.18% (Feb 2017 cohort) | cohort_retention | 10 Dec |
| Weakest month-6 cell among full cohorts | 0.11% (Nov 2017 cohort) | cohort_retention | 10 Dec |
| Zero-customer cells in months 0-6 | 0 | cohort_retention | 10 Dec |
| RFM reference date | 30 Aug 2018 | rfm_base | 11 Dec |
| Avg spend per customer | 141.57 (min 0.85, max 13,440.00) | rfm_base | 11 Dec |
| F buckets (1 / 2 / 3+ orders) | 90,315 / 2,562 / 227 | rfm_base | 11 Dec |
| M5 lower bound | 179.90 | rfm_base | 11 Dec |
| Revenue share of one-order customers (F1) | about 94.5% | R x F grid | 11 Dec |
| RFM segments (7) | New - High Value, New, At Risk - High Value, At Risk, Lost, Loyal, Champions | rfm_segments | 12 Dec |
| Customers per segment | Lost 32,748; New 21,605; New - High Value 14,441; At Risk 11,093; At Risk - High Value 10,428; Loyal 1,594; Champions 1,195 | Segment summary | 12 Dec |
| Revenue share: New - High Value | 29.26% (3,856,546.44; avg spend 267.06) | Segment summary | 12 Dec |
| Revenue share: Lost | 27.41% (3,612,590.69; avg spend 110.31) | Segment summary | 12 Dec |
| Revenue share: At Risk - High Value | 24.07% (3,172,531.57; avg spend 304.23) | Segment summary | 12 Dec |
| Revenue share: New | 9.10% (1,199,382.97) | Segment summary | 12 Dec |
| Revenue share: At Risk | 4.66% (614,620.42) | Segment summary | 12 Dec |
| Revenue share: Loyal | 3.05% (401,478.30; avg recency 319 days) | Segment summary | 12 Dec |
| Revenue share: Champions | 2.46% (323,876.74) | Segment summary | 12 Dec |
| High Value one-time segments (New + At Risk) | 26.7% of customers, 53.3% of revenue | Segment summary | 12 Dec |
| Champions + Loyal | 2,789 customers (3.0%), 5.51% of revenue | Segment summary | 12 Dec |
| One-time customers in M5 | 17,206 (18.5% of customers), about 52% of revenue | R x M heatmap | 12 Dec |
| r1 x m5 cell (labelled Lost) | 3,538 customers, 10.8% of revenue | R x M heatmap | 12 Dec |
| RFM exports | rfm_segments.csv 93,105 lines; rfm_segment_summary.csv 8 lines | data/processed | 12 Dec |
| Delivered orders with a delivery date (order_delivery) | 96,203 (96,211 minus 8) | order_delivery | 14 Dec |
| Avg delivery days vs avg estimated days | 12.5 vs 24.3 | Piece 2 | 14 Dec |
| Delivery days range | 0 to 210 | Piece 2 | 14 Dec |
| Delay days range (negative = early) | -147 to +188 | Piece 2 | 14 Dec |
| Negative delivery days | 0 | Piece 2 | 14 Dec |
| Late orders (delay > 0) | 6,531 (6.79%) | Piece 2 | 14 Dec |
| Orders by delay bucket (on time / 1-3 / 4-7 / 8+) | 89,672 / 1,869 / 1,802 / 2,860 | Piece 3 | 14 Dec |
| Share of orders by delay bucket | 93.21% / 1.94% / 1.87% / 2.97% | Piece 3 | 14 Dec |
| Share of late orders that are 8+ days late | 43.8% (2,860 of 6,531) | Piece 3 | 14 Dec |
| Avg review score by delay bucket | 4.29 / 3.29 / 2.10 / 1.70 | Piece 4 | 14 Dec |
| Share of 1-2 star reviews by delay bucket | 9.25% / 32.14% / 67.62% / 79.27% | Piece 4 | 14 Dec |
| Reviewed orders in order_delivery | 95,560 (643 without a review) | Piece 4 | 14 Dec |





Note: retention counts a customer in month N only if they ordered in (cohort month + N). Same-month repeats and returns after month 6 are not included, so these figures are not comparable with the 3.00% repeat rate. Do not add the monthly percentages together.
Note: RFM revenue shares are historical spend, not predicted value. The heatmap grid sums to about 94.4% because of rounding; the exact F1 share is about 94.5%.
Note: review gaps by delay bucket are associations, not proof of cause. Seller, product and region are not controlled for.