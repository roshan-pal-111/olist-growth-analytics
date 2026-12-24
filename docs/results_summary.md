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
| Customers with a first delivered order and a delivery date | 93,096 (93,104 minus 8) | Step 7b Piece 2 | 15 Dec |
| Repeat customers in that group | 2,789 (matches Step 5) | Step 7b Piece 2 | 15 Dec |
| Customers by first-order bucket (on time / 1-3 / 4-7 / 8+) | 86,744 / 1,820 / 1,749 / 2,783 | Step 7b Piece 3 | 15 Dec |
| Repeat customers by first-order bucket | 2,629 / 44 / 42 / 74 | Step 7b Piece 3 | 15 Dec |
| Repeat rate by first-order bucket | 3.03% / 2.42% / 2.40% / 2.66% | Step 7b Piece 3 | 15 Dec |
| Repeat rate, all late first orders combined | 2.52% (160 of 6,352) | Piece 3, my arithmetic | 15 Dec |
| Repeat-rate gap, on time vs late | about 0.5 percentage points (3.03% vs 2.52%) | Piece 3, my arithmetic | 15 Dec |
| Late % by state, range | 2.76% (AM) to 21.46% (AL) | Step 7b Piece 4 | 15 Dec |
| Worst 3 states by late % | AL 21.46% (396 orders), MA 17.53% (713), SE 15.36% (332) | Step 7b Piece 5 | 15 Dec |
| Worst 3 states, share of all late orders | 4.0% (261 late orders) | Piece 5 | 15 Dec |
| Worst 3 states, share of revenue | 1.9% (0.60 + 0.88 + 0.43) | Piece 5 | 15 Dec |
| RJ | 12,310 orders, 12.14% late, 22.89% of all late orders, 13.29% of revenue | Piece 5 | 15 Dec |
| SP | 40,399 orders, 4.50% late, 27.82% of all late orders, 38.35% of revenue | Piece 5 | 15 Dec |
| MG | 11,319 orders, 4.59% late, 7.95% of all late orders, 11.75% of revenue | Piece 5 | 15 Dec |
| BA | 3,253 orders, 12.17% late, 6.06% of all late orders, 3.74% of revenue | Piece 5 | 15 Dec |
| States with too few orders to trust their rates | RR 40, AP 67, AC 80, AM 145 | Piece 4 | 15 Dec |
| Estimate: extra repeat customers if all late first orders were on time | about 32 (6,352 x 0.51 points). ESTIMATE, ceiling only, assumes the whole gap is caused by lateness | Piece 3, my arithmetic | 15 Dec |
| Review test population | 95,560 reviewed orders (6,378 late, 89,182 on time or early) | stats_tests.ipynb | 16 Dec |
| Unreviewed share, late vs on time | 153 of 6,531 (2.3%) vs 490 of 89,672 (0.5%) | my arithmetic | 16 Dec |
| Mean review score, late vs on time | 2.271 vs 4.291 | Cell 2 | 16 Dec |
| Std dev of review score, late vs on time | 1.572 vs 1.148 | Cell 2 | 16 Dec |
| 1-2 star share, late vs on time | 62.40% vs 9.25% | Cell 2 | 16 Dec |
| Score distribution, late (1 to 5 stars) | 3,430 / 550 / 694 / 648 / 1,056 | Cell 2 crosstab | 16 Dec |
| Score distribution, on time (1 to 5 stars) | 5,885 / 2,363 / 7,201 / 18,195 / 55,538 | Cell 2 crosstab | 16 Dec |
| Mean difference (late - on time) | -2.020 stars, 95% CI [-2.059, -1.981] | Cell 3 | 16 Dec |
| Welch's t-test | t = -100.75, df = 6,873, p < 0.001 | Cell 3 | 16 Dec |
| Cohen's d (weighted pooled SD 1.181) | -1.710 | Cell 3 | 16 Dec |
| Mann-Whitney U | 102,960,469, p < 0.001 | Cell 4 | 16 Dec |
| P(random late order scores higher than random on-time order) | 0.181 | Cell 4 | 16 Dec |
| Median review score, late vs on time | 1 vs 5 | Cell 4 | 16 Dec |
| Repeat rate, late vs on-time first order | 2.52% (160 of 6,352) vs 3.03% (2,629 of 86,744) | Cell 5 | 16 Dec |
| Repeat-rate gap (tested) | -0.51 points, 95% CI [-0.91, -0.11] | Cell 5 | 16 Dec |
| Two-proportion z-test | z = -2.31, p = 0.0209 | Cell 5 | 16 Dec |
| Cohen's h (repeat rate) | -0.031 | Cell 5 | 16 Dec |
| Estimate: extra repeat customers with CI range | about 32, range about 7 to 58. ESTIMATE; assumes the whole gap is caused by lateness | my arithmetic from Cell 5 | 16 Dec |
| Overall avg review score (order_delivery) | 4.16 (95,560 reviewed orders) | Export 1 checksum | 17 Dec |
| Dashboard revenue (fact_orders) | 13,179,777.95 | Export 1 checksum | 17 Dec |
| Dashboard AOV | 137.00 | Export 1 checksum | 17 Dec |
| Revenue of the 8 orders with no delivery date | 1,249.18 (13,181,027.13 minus 13,179,777.95) | Gap query | 17 Dec |
| The 8 orders by purchase month | May 2017: 1 (179.00); Nov 2017: 1 (117.30); Jun 2018: 3 (485.89); Jul 2018: 3 (466.99) | Gap query | 17 Dec |
| Nov 2017 revenue, Power BI vs SQL | 987,648.07 vs 987,765.37 (gap 117.30, explained) | Power BI chart | 17 Dec |
| State 4: PI | 475 orders, 13.89% late, 0.64% of revenue | state_delivery.csv | 17 Dec |
| State 5: CE | 1,273 orders, 13.83% late, 1.65% of revenue | state_delivery.csv | 17 Dec |
| Step 8: avg review, on time vs late | 4.29 vs 2.27 (late scores 2.02 lower), Cohen's d = -1.71 | stats_tests.ipynb (from 16 Dec log) | 16 Dec |
| Step 8: repeat rate, on time vs late | 3.03% vs 2.52% (gap -0.51 points), p = 0.0209, h = -0.031 | stats_tests.ipynb (from 16 Dec log) | 16 Dec |
| Power BI exports | fact_orders.csv 96,204 lines (12.2 MB); cohort_retention.csv 120; repeat_by_first_bucket.csv 5; state_delivery.csv 28 | data/processed | 17 Dec |
| fact_items export | 109,872 rows, 96,203 distinct orders, SUM(price) 13,179,777.95, 74 categories | Export 5 checksum | 18 Dec |
| fact_payments export | 98,380 rows, 96,203 distinct orders, total payment value 15,374,496.52 (grouped sum = order-level sum) | Export 6 checksums | 18 Dec |
| Extra payment rows (orders with 2+ payment types) | 2,177 (98,380 minus 96,203) | my arithmetic | 18 Dec |
| rfm_segments loaded in Power BI | 93,104 rows | Power BI Table view | 18 Dec |
| Power BI relationships (final) | 3: fact_items, fact_payments and dim_date to fact_orders (one to many, single direction) | Manage relationships | 18 Dec |
| dim_date | 608 days, 1 Jan 2017 to 31 Aug 2018 | Power BI Table view | 18 Dec |
| Dashboard KPI cards (Page 1) | Total Revenue 13.18M; Orders 96,203; AOV 137.00; Avg Review 4.16; Late Delivery 6.79%; Repeat Customer 3.00% | Power BI cards, match SQL | 18 Dec |
| Top 3 categories (dashboard) | health_beauty 1,229,557.50; watches_gifts 1,163,187.91; bed_bath_table 1,022,955.77 | Chart tooltips | 18 Dec |
| Top 3 categories, combined | 3,415,701.18 = about 25.9% of 13,179,777.95. ESTIMATE of share, my arithmetic | my arithmetic | 18 Dec |
| Top 3 states (dashboard) | SP 5,054,516.95 (38.35%); RJ 1,751,433.85 (13.29%); MG 1,548,206.88 (11.75%) | Chart tooltips | 18 Dec |
| Top 3 states, combined | 8,354,157.68 = about 63.4% of dashboard revenue | my arithmetic | 18 Dec |
| Payment value share (dashboard) | credit_card 12.06M (78.46%); boleto 2.76M (17.97%); voucher 0.34M (2.23%); debit_card in the legend, share not read | Donut labels | 18 Dec |
| Payment value total (dashboard) | 15.37M on the card (15,374,496.52 from SQL checksums). Includes freight, not revenue | Temp card, Export 6 | 18 Dec |
| Payment value of the 8 excluded orders | 1,378.92 (15,375,875.44 minus 15,374,496.52). Not queried | my arithmetic | 18 Dec |
| MoM growth in Power BI | Feb 2017 +109.5%; Mar 2017 +53.4%; Nov 2017 +52.4%; Dec 2017 -26.5%; Jan 2017 blank; Jan 2018 +27.4% (matches SQL where SQL was quoted) | Check table (dim_date axis) | 18 Dec |
| Revenue, Nov 2017 and Dec 2017 (dashboard) | 987,648.07 and 726,033.19; together 1,713,681.26 (slicer test) | Check table, Total Revenue card | 18 Dec |
| cohort_retention in Power BI | 119 rows, 7 columns, no relationships | Table view, Model view | 19 Dec |
| Heatmap checks | Feb 2017 M1 0.18; Oct 2017 M1 0.72; Nov 2017 M6 0.11; Aug 2018 row only month 0 | Power BI matrix, match decisions 57-59 | 19 Dec |
| Avg retention curve (14 mature cohorts, base 55,267) | M1 0.48; M2 0.36; M3 0.26; M4 0.29; M5 0.24; M6 0.23 (percent) | Power BI line chart, match SQL | 19 Dec |
| Segment customers (Power BI) | Lost 32,748; New 21,605; New - High Value 14,441; At Risk 11,093; At Risk - High Value 10,428; Loyal 1,594; Champions 1,195; total 93,104 | Temp table, match SQL | 19 Dec |
| Segment revenue total (Power BI) | 13,181,027.13 (includes the 8 orders with no delivery date; Page 1 is 13,179,777.95) | Temp table | 19 Dec |
| Customer share vs revenue share (percent) | New - High Value 15.5 vs 29.3; Lost 35.2 vs 27.4; At Risk - High Value 11.2 vs 24.1; New 23.2 vs 9.1; At Risk 11.9 vs 4.7; Loyal 1.7 vs 3.0; Champions 1.3 vs 2.5 | Bar chart labels | 19 Dec |
| Avg spend per customer | New - High Value 267.06; Lost 110.31; At Risk - High Value 304.23; New 55.51; At Risk 55.41; Loyal 251.87; Champions 271.03; all customers 141.57 | Segment table | 19 Dec |
| Page 2 cards | Repeat Customer 3.00%; One-time Customer 97.00% | Power BI cards, match decisions 54 and 64 | 19 Dec |
| Page 2 stand-alone visuals | Heatmap, curve, RFM bar chart, segment table and cards do not respond to Page 1 slicers | Decisions 103, 105, 119 | 19 Dec |
| Page 3: avg review by delay bucket | 4.29 / 3.29 / 2.10 / 1.70 | Power BI, matches decision 81 | 20 Dec |
| Page 3: repeat rate by first-order bucket | 3.03% / 2.42% / 2.40% / 2.66% | Power BI, matches decision 84 | 20 Dec |
| Page 3: late % by state, top 10 | AL 21.46; MA 17.53; SE 15.36; PI 13.89; CE 13.83; RR 12.50 (40 orders, 5 late); BA 12.17; RJ 12.14; PA 11.25 (942 orders, 106 late); ES 10.74 (1,992 orders, 214 late) | state_delivery.csv, matches chart | 20 Dec |
| Page 3: avg delivery vs estimated days | 12.5 vs 24.3 | Power BI cards, match decision 79 | 20 Dec |
| seller_summary export | 625 sellers (30+ orders), 626 CSV lines | Export 7 | 20 Dec |
| seller_short uniqueness | 3,095 sellers, 3,095 distinct 8-character prefixes | Collision check | 20 Dec |
| Top seller | 4869f7a5 (SP): 1,124 orders, 226,987.93, avg review 4.15, late 10.50% | seller_summary | 20 Dec |
| Top 10 sellers combined revenue | 1,753,401.00 (about 13.3% of 13,181,027.13; share is my arithmetic) | Power BI table total, matches KPI 6a | 20 Dec |
| Top 10 sellers: location and range | 9 of 10 in SP (BA at rank 2); late % 3.45% to 10.50%; lowest review 3.50 (7c67e144, rank 5) | seller_summary | 20 Dec |
| Bottom 10 sellers by avg review (30+ orders) | 2.39 (1ca7077d) to 3.34 (ad781527); verified against pandas | seller_summary | 20 Dec |
| Bottom 10: high late rates | 4 of 10 above 20% late: 54965bbe 30.14%, ad781527 31.58%, 2a1348e9 27.08%, a49928bc 21.88% (national 6.79%) | seller_summary | 20 Dec |
| Bottom 10 combined revenue | 104,909.73 (about 0.8% of revenue). ESTIMATE of share, my arithmetic | my arithmetic | 20 Dec |
| A/B baseline: eligible customers | 55,778 | ab_simulation.ipynb | 21 Dec |
| A/B baseline: 180-day later-day repeat rate | 1.98% (1,107) | ab_simulation.ipynb | 21 Dec |
| Sample size per group (10% / 20% / 30% lift) | 81,274 / 21,233 / 9,834 | ab_simulation.ipynb | 21 Dec |
| Total run time (10% / 20% / 30% lift) | 33.1 / 13.1 / 9.3 months | ab_simulation.ipynb | 21 Dec |
| SIMULATED result, control vs treatment | 1.92% vs 2.45%, diff 0.53 points, 95% CI [0.25, 0.81], p = 0.0002 | ab_simulation.ipynb | 21 Dec |
| Simulated power | 79.8% | ab_simulation.ipynb | 21 Dec |
| Online Retail II: customers / invoices | 5,839 / 36,415 | online_retail_rfm.ipynb | 22 Dec |
| Online Retail II: revenue (GBP) | 16,575,833.85 | online_retail_rfm.ipynb | 22 Dec |
| Repeat customers, Online Retail II vs Olist | 72.4% vs 3.0% | notebook, Step 5 | 22 Dec |
| Champions + Loyal revenue share, vs Olist | 96.7% vs 5.51% | notebook, Step 6 | 22 Dec |
| Top 20% spenders' revenue share, vs Olist | 76.6% vs 56.6% | notebook, rfm_base | 22 Dec |
| ESTIMATE: avg review rise if late orders scored like on-time ones | about 0.13 stars (6,378 x 2.02 / 95,560); ceiling, assumes lateness causes the whole gap | memo, my arithmetic | 24 Dec |
| ESTIMATE: extra item revenue from the repeat gap | about R$4,400, range R$1,000 to R$7,900 (32, 7, 58 customers x R$137); one extra order each, 20-month window | memo, my arithmetic | 24 Dec |
| ESTIMATE: RJ share of the impact (22.89% of late orders) | review rise about 0.03 stars; about 7 repeat customers (2 to 13); about R$1,000 (R$200 to R$1,800); assumes RJ late orders behave like average | memo, my arithmetic | 24 Dec |
| High Value one-time segments, customer count | 24,869 (14,441 + 10,428) | Segment summary, my arithmetic | 24 Dec |




Note: the A/B test is a SIMULATION with an assumed lift, not evidence that free shipping works.
Note: Online Retail II covers identified customers only; partial returns remain in revenue. Compare percentages with Olist, not money amounts.
Note: Page 3 seller tables and the state and repeat-rate charts are stand-alone and ignore slicers. Seller revenue comes from clean_orders (96,211 orders), so it can differ from Page 1 (96,203 orders) by up to 1,249.18 in total. Seller late % and reviews are order-level; multi-seller orders share them. Low-review sellers have 38 to 187 orders, so their figures are unstable. All of this is association, not cause.
Note: Page 2 (Customer and Retention) is built from stand-alone tables (cohort_retention, rfm_segments), so the Page 1 state and date slicers do not change it. Its revenue total (13,181,027.13) includes 8 delivered orders with no delivery date; Page 1 (13,179,777.95) excludes them. Customer and revenue shares are historical spend, not predicted value. Suggested actions are hypotheses, not tested results.
Note: Page 1 cards for state and date slicers: Repeat Customer % uses rfm_segments, which is stand-alone, so it stays 3.00% under any slicer. Category Revenue and Payment Value are filtered through fact_orders; a category slicer would not filter fact_orders, so none was built. Payment value includes freight and vouchers and is not revenue. The Total row of the MoM check table is not a monthly value; never quote it.
Note: dashboard revenue (13,179,777.95) is 1,249.18 below the full delivered revenue (13,181,027.13) because 8 delivered orders have no delivery date and are not in order_delivery. Never SUM or average late % across states; the national late % (6.79%) comes from fact_orders.
Note: repeat rate by delay bucket counts a customer as repeat only if a later delivered order exists inside Jan 2017 - Aug 2018. Customers whose first order was late in the window had less time to return, so the gap may be slightly exaggerated. Late buckets have only 42 to 74 repeat customers. State shares use 96,203 orders (not 96,211), so they differ slightly from KPI 3. Late % by state is by customer state, not seller state. All of this is association, not cause.
Note: retention counts a customer in month N only if they ordered in (cohort month + N). Same-month repeats and returns after month 6 are not included, so these figures are not comparable with the 3.00% repeat rate. Do not add the monthly percentages together.
Note: RFM revenue shares are historical spend, not predicted value. The heatmap grid sums to about 94.4% because of rounding; the exact F1 share is about 94.5%.
Note: review gaps by delay bucket are associations, not proof of cause. Seller, product and region are not controlled for.
Note: Step 8 results are associations, not proof of cause. Seller, product and region are not controlled for. Review tests drop 643 unreviewed orders, and the unreviewed share is higher among late orders (2.3% vs 0.5%). The repeat-rate gap has a small effect size (h = -0.031) and may be slightly exaggerated by shorter follow-up time for late first orders.