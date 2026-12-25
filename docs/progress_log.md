# Progress Log - Olist E-commerce Growth Analytics

Project window: Mon 30 Nov 2026 to Sun 27 Dec 2026
Update this file at the end of EVERY session and re-upload it to the Claude Project
(replace the old version, do not keep two copies).

---

- Current week: 4
- Current step: Step 10b (final memo) DONE.
- Next planned task: Sat 26 Dec - README, screen recording, clean repo. Then LinkedIn, resume and pitch (27 Dec).
- Open gaps: screen recording; decision 100; resume bullet 4; README notes

## Session entries (newest at the bottom)

### [Date] - Day [n] - Step [x]: [name]
- Hours spent: [h]
- Done:
  - [item]
- In progress:
  - [item]
- Blocked (and why):
  - [item]
- Key numbers found:
  - [e.g. total delivered revenue = ..., repeat rate = ...]
- Next session first task: [task]

---

### Mon 30 Nov 2026 - Day 1 - Setup  (fill in after the session)
- Hours spent: [4 hours]
- Done:
  - Python 3.13.9, PostgreSQL 19 + pgAdmin, VS Code, Git 2.53, Power BI Desktop installed
  - Database `olist` created, SELECT 1 works
  - Git identity set to Roshan Pal
  - GitHub repo olist-growth-analytics created, cloned, folders made
  - .gitignore tested (.env ignored), pushed
  - venv created, libraries installed, imports verified, requirements.txt pushed
  - 9 Olist CSVs verified in data/raw
  - Claude Project created, 4 files uploaded
- In progress:
  - none
- Blocked (and why):
  - none
- Key numbers found: none yet
- Next session first task: Tue 1 Dec - SQL basics, explore the 9 CSVs in pandas, save head() of each table

### Tue 1 Dec 2026 - Day 2 - Pre-Step 1: SQL basics and CSV exploration
- Hours spent: 3
- Done:
  - Explored all 9 CSVs in pandas with python/explore.py (shape, nulls)
  - Saved first 5 rows of each table to docs/sample_rows.md
  - Learned SELECT, WHERE, ORDER BY, LIMIT, COUNT, GROUP BY, HAVING, DISTINCT
  - Learned INNER JOIN vs LEFT JOIN on practice tables
- In progress:
  - none
- Blocked (and why):
  - none
- Key numbers found:
  - Row counts: customers 99,441; geolocation 1,000,163; order_items 112,650; order_payments 103,886; order_reviews 99,224; orders 99,441; products 32,951; sellers 3,095; category_translation 71
  - Nulls in orders: approved 160, carrier date 1,783, customer delivery date 2,965
  - Products: 610 rows with no category name
- Next session first task: Wed 2 Dec - Step 1a: data types, PRIMARY KEY, FOREIGN KEY, write 01_schema.sql

### Wed 2 Dec 2026 - Day 3 - Step 1a: Schema design
- Hours spent: 3
- Done:
  - Learned data types, PRIMARY KEY, FOREIGN KEY, composite keys
  - Wrote sellers and products myself; reviewed and fixed orders, order_items, order_payments
  - 01_schema.sql runs in pgAdmin; all 9 tables created in olist
  - Pushed to GitHub
- In progress:
  - none
- Blocked (and why):
  - none
- Key numbers found: none (schema only, tables are empty)
- Next session first task: Thu 3 Dec - Step 1b, write python/load_data.py, load all CSVs, compare row counts

### Thu 3 Dec 2026 - Day 4 - Step 1b: Load data
- Hours spent: [your actual hours]
- Done:
  - Wrote python/load_data.py (.env credentials, SQLAlchemy engine, TRUNCATE then re-load, parents before children, date parsing, Int64 for products)
  - Loaded all 9 tables; no foreign key errors
  - verify_counts(): CSV vs DB counts all PASS
  - Spot-checks: date types OK, nulls preserved (160 / 1,783 / 2,965)
- In progress:
  - none (Step 1c ER diagram is next)
- Blocked (and why):
  - none
- Key numbers found:
  - customers: 99,441 customer_id rows, 96,096 distinct customer_unique_id
  - Final DB row counts equal CSV counts for all 9 tables
- Next session first task: Fri 4 Dec - Step 1c ER diagram (dbdiagram.io), learn JOINs, start cleaning audit

### Fri 4 Dec 2026 - Day 5 - Step 1c and 2a: ER diagram, JOINs, cleaning audit
- Hours spent: 3
- Done:
  - ER diagram drawn in dbdiagram.io (9 tables, 6 FKs plus 1 logical join), saved to docs/er_diagram.png
  - INNER vs LEFT JOIN practised on temp tables, then on real data (112,650 items vs 111,023 with INNER JOIN)
  - Audit of order_reviews, order_payments, order_items; orders without items or payments
  - Created view order_review_summary in sql/02_cleaning.sql, verified (98,673 rows = 98,673 orders; LEFT JOIN from orders stays 99,441)
  - Confirmed analysis window Jan 2017 to Aug 2018 and updated kpi_definitions.md
  - Decisions 19-30 logged; everything pushed to GitHub
- In progress:
  - 02_cleaning.sql has only 1 view so far (order_payment_summary and clean_orders still to write)
  - Illogical date checks not started
- Blocked (and why):
  - none
- Key numbers found:
  - 1,627 order items lose their category under INNER JOIN (1,603 no category, 24 untranslated)
  - 547 orders have 2+ reviews; 768 orders have no review; 156 ties on latest date, 31 of them with different scores
  - 2,961 orders have 2+ payment rows; 775 orders have no items (none delivered); 1 delivered order has no payment (3 items, 134.97)
  - Analysis window: Jan 2017 to Aug 2018 (2016 sparse, Sep-Oct 2018 none delivered)
- Next session first task: Sat 5 Dec - illogical date checks, then views order_payment_summary and clean_orders, then Step 3 KPIs

### Sat 5 Dec 2026 - Day 6 - Step 2b and 3a: Cleaning views and first KPIs
- Hours spent: 3
- Done:
  - Illogical date checks on delivered orders (188 carrier-date issues, none in customer dates)
  - Views created and verified: order_payment_summary, order_revenue, clean_orders
  - 03_kpi_queries.sql: monthly orders/revenue/AOV, top 10 categories, revenue by state, payment split, reconciliation
  - Category and state breakdowns each sum to 13,181,027.13
  - Decisions 31-39 logged
  - Optional: order-level split of the 2,755.43 gap
- In progress:
  - Seller ranking (Step 3b)
- Blocked (and why):
  - none
- Key numbers found:
  - clean_orders: 96,211 delivered orders, 93,104 customers, revenue 13,181,027.13, AOV about 137.00
  - Top 3 states = 63.40% of revenue; top 10 categories = about 62.5%
  - Card + boleto = about 96% of payment value
  - GMV 15,373,120.01 vs paid 15,375,875.44 (gap 2,755.43)
- Next session first task: Sun 6 Dec - Step 3b: seller ranking, then push everything to GitHub

### Sun 6 Dec 2026 - Day 7 - Step 3b: Seller KPIs and final reconciliation
- Hours spent: 3
- Done:
  - Seller revenue and orders (item-level price, clean_orders as filter only)
  - Seller revenue reconciled: 2,945 sellers sum to 13,181,027.13
  - Seller review score, seller delay and late %, combined seller summary with RANK
  - 30-order minimum rule for quality rankings; coverage checked
  - KPI 6a to 6e saved in 03_kpi_queries.sql with "Checked:" comments
  - Decisions 40-46 logged
  - Pushed to GitHub
- In progress:
  - none
- Blocked (and why):
  - none
- Key numbers found:
  - 2,945 sellers with delivered sales; top seller 226,987.93 (1.72%); top 10 sellers about 13.3% of revenue
  - 1,272 multi-seller orders (about 1.3%)
  - 625 sellers have 30+ orders and bring 77.16% of revenue
  - 8 delivered orders in the window have no delivery date
  - Busiest sellers deliver about 9.5 to 13 days before the estimate on average, yet 5% to 10.5% of their orders are late
- Next session first task: Mon 7 Dec - window function basics on a 5-row example (ROW_NUMBER, RANK, DENSE_RANK, LAG, SUM OVER)

---

### Mon 7 Dec 2026 - Day 8 - Step 4 prep: Window function basics
- Hours spent: 2
- Done:
  - Practised ROW_NUMBER, RANK, DENSE_RANK on a 5-row temp table with a tie
  - LAG for MoM growth and SUM OVER for running total and percent of total (practice table)
  - Ran MoM growth + running total on Olist clean_orders (20 rows, last running total 13,181,027.13 matches KPI 1)
- In progress:
  - RANK vs DENSE_RANK tie logic not yet solid (400/400/400/300 exercise unanswered)
- Blocked (and why):
  - none
- Key numbers found:
  - Peak month Nov 2017: 987,765.37 (+52.4% MoM); Dec 2017 -26.5%
  - Revenue flat to slightly down Jun-Aug 2018
- Next session first task: Tue 8 Dec - redo RANK tie exercise, then Step 4a (MoM growth, running total, top seller per category with RANK)

### Tue 8 Dec 2026 - Day 9 - Step 4a: MoM growth, running total, top seller per category
- Hours spent: 1.5
- Done:
  - Redid RANK/DENSE_RANK tie exercise: DENSE_RANK tied rows must share a number (1,2,2,2,3). Now solid.
  - Finalised KPI 7: monthly revenue, MoM growth, running total (two CTEs, LAG once)
  - Built KPI 8: top seller per category with RANK + PARTITION BY (3 CTE steps)
  - Verified: 20 months, last running_total 13,181,027.13; 74 categories, no rank-1 ties
- In progress:
  - none
- Blocked (and why):
  - none
- Key numbers found:
  - Nov 2017 peak 987,765.37 (+52.4%); Dec 2017 -26.5%; 2018 flat (0.4% May, -12.4% Jun, +1.4% Jul, -3.4% Aug)
  - Top seller share of category: health_beauty 6.4%, watches_gifts 17.1%, cool_stuff 21.9%, garden_tools 21.9%
- Next session first task: Wed 9 Dec - Step 4b and 5a: customer order sequence with ROW_NUMBER, repeat customers, first-purchase month per customer_unique_id

### Wed 9 Dec 2026 - Day 10 - Step 4b and 5a: Order sequence, repeat rate, cohort month
- Hours spent: 1
- Done:
  - ROW_NUMBER practice (tie-breaker idea); order_seq on clean_orders, verified
  - Repeat customers and repeat rate
  - First-purchase month (cohort month) and cohort sizes for 20 months
- In progress: none
- Blocked: none
- Key numbers found:
  - Order sequence: 93,104 / 2,789 / 227 / 47 / ... sums to 96,211; max 15 orders for one customer
  - Repeat customers 2,789 of 93,104 = 3.00%; repeat orders 3,107 (3.2% of orders)
  - Cohorts: Jan 2017 718; Nov 2017 7,061 (largest); 2018 about 5,900 to 6,800 a month; total 93,104
- Next session first task: Thu 10 Dec - Step 5b: month_index, retention %, export cohort_retention.csv


### Thu 10 Dec 2026 - Day 11 - Step 5b: Cohort retention
- Hours spent: 2
- Done:
  - month_index per order (96,211 rows, index 0-19)
  - Retention grid months 0-6 with generate_series, true zeros and follow-up flags
  - View cohort_retention created and verified (119 rows)
  - Weighted average retention curve on 14 mature cohorts
- In progress:
  - cohort_retention.csv export (confirm header + 120 lines)
- Blocked (and why):
  - none (fixed: wrong CREATE VIEW body, and SQL typed into PowerShell)
- Key numbers found:
  - Avg retention (14 cohorts, base 55,267): M1 0.48%, M2 0.36%, M3 0.26%, M4 0.29%, M5 0.24%, M6 0.23%
  - Best month-1 cell: Oct 2017 0.72%; lowest: Feb 2017 0.18%
  - No zero cells in months 0-6 among observable cells
- Next session first task: Fri 11 Dec - Step 6a: RFM base table


### Fri 11 Dec 2026 - Day 12 - Step 6a: RFM base table
- Hours spent: 2
- Done:
  - Raw RFM per customer_unique_id from clean_orders; checks passed (93,104 customers, monetary 13,181,027.13)
  - R and M scored with NTILE(5) (tie-break by customer_unique_id); F in 3 rule-based buckets
  - View rfm_base created and verified in 05_rfm_segmentation.sql
  - R x F grid (15 cells): customers sum to 93,104, revenue share sums to 100%
- In progress:
  - Segment rules (Step 6b)
- Blocked (and why):
  - none
- Key numbers found:
  - Reference date 30 Aug 2018 (last delivered order 29 Aug 2018); recency range 1 to 602 days
  - Avg spend per customer 141.57; min 0.85; max 13,440.00
  - R and M buckets: 18,621 x4 + 18,620. M5 starts at 179.90; R5 = last 92 days
  - F buckets: 90,315 / 2,562 / 227 (2,562 + 227 = 2,789 repeat customers)
  - F1 customers carry about 94.5% of revenue (about 12.46M of 13.18M)
  - About 98% of customers in every R band have F = 1
- Next session first task: Sat 12 Dec - Step 6b: define segments (CASE), customers and revenue share per segment, export rfm_segments.csv


### Sat 12 Dec 2026 - Day 13 - Step 6b: RFM segments
- Hours spent: 3
- Done:
  - Designed 7 segments (ordered CASE on rfm_base); view rfm_segments created
  - Checks passed: 93,104 customers, 0 null segments, revenue 13,181,027.13, Champions + Loyal = 2,789
  - Segment summary run; rfm_segments.csv (93,105 lines) and rfm_segment_summary.csv (8 lines) exported
  - Seaborn R x M heatmap (one-time buyers): count grid 90,315, revenue grid about 94.4%
  - 05_rfm_segmentation.sql made re-runnable (drop children before parents); committed and pushed
- In progress: none
- Blocked (and why): none (fixed: DROP VIEW rfm_base failed because rfm_segments depends on it)
- Key numbers found:
  - New - High Value 29.26% of revenue, Lost 27.41%, At Risk - High Value 24.07%, New 9.10%, At Risk 4.66%, Loyal 3.05%, Champions 2.46%
  - The two High Value one-time segments = 26.7% of customers, 53.3% of revenue
  - Champions + Loyal = 2,789 customers, 5.51% of revenue
  - m_score 5 column is about 52% of revenue; recency barely changes it
  - r1 x m5 cell: 3,538 customers, 10.8% of revenue, labelled Lost
- Next session first task: Sun 13 Dec - buffer and review, update results_summary.md, push logs, start resume draft

### Sun 13 Dec 2026 - Day 14 - Week 2 checkpoint: mock interviews, log check, resume draft v1
- Hours spent: 3
- Done:
  - Cohort mock interview (4 questions): customer_unique_id reason, cohort = month of first delivered order, retained in month N = cohort month + N, why retention is low, follow-up caveat, repeat rate vs month-1 gap
  - RFM mock interview (4 questions): R/F/M calculations, reference date +1 day, NTILE for R and M vs rule-based F, 7 segments with ordered CASE, target segment and measurement
  - Logs check: kpi_definitions matches the SQL CASE; RFM reference date row fixed and logged
  - Resume draft v1: bullets 1 and 2 reviewed and explained; bullet 3 set up with placeholders
- In progress:
  - Weak spots to re-practise out loud: month N = cohort month + N; r_score 3 is At Risk, not Lost; the reference date +1 day
  - Bullet 4 (dashboard and memo) not reviewed yet
  - m_score 4 lower bound not checked yet (query given)
- Blocked (and why): none
- Key numbers found: none new
- Next session first task: Mon 14 Dec - Step 7a: delivery days, estimated days, delay days, delay buckets, average review score per bucket (06_delivery_analysis.sql)

### Mon 14 Dec 2026 - Day 15 - Step 7a: Delivery timing, delay buckets, review by bucket
- Hours spent: 2
- Done:
  - Delivery days, estimated days and delay days per order (date subtraction with ::date)
  - Sanity check on the full population (96,203 orders, 0 negative delivery days)
  - Four delay buckets with counts and percentages
  - Average review score and % 1-2 star per bucket
  - View order_delivery created and verified (96,203 rows = 96,203 distinct orders)
  - 06_delivery_analysis.sql saved and run end to end in pgAdmin
- In progress:
  - Verify query under the view not re-run from the saved file (optional 10-second check)
  - m_score 4 lower-bound query from Sunday still open
  - Bullet 4 of the resume (dashboard and memo) not reviewed yet
- Blocked (and why): none
- Key numbers found:
  - Avg delivery 12.5 days vs avg estimate 24.3 days
  - Late orders 6,531 = 6.79% of 96,203
  - Buckets: 89,672 / 1,869 / 1,802 / 2,860 (93.21 / 1.94 / 1.87 / 2.97%)
  - Avg review: 4.29 / 3.29 / 2.10 / 1.70
  - 1-2 star share: 9.25 / 32.14 / 67.62 / 79.27%
  - 8+ days late = 43.8% of late orders
- Next session first task: Tue 15 Dec - Step 7b: repeat purchase rate by delay bucket (first order per customer), then late % and average delay by state


### Tue 15 Dec 2026 - Day 16 - Step 7b: Repeat rate by delay bucket, state delivery
- Hours spent: 1
- Done:
  - Checked the 8 orders with no delivery date: each is the customer's only delivered order
  - First delivered order per customer with its delay bucket (93,096 customers, 2,789 repeat)
  - Repeat rate by first-order delay bucket
  - Late % and average delay by state (27 states)
  - States ranked by late %, with share of all late orders and revenue share
  - Pieces 6 to 8 added to 06_delivery_analysis.sql
  - Decisions 83-86 logged
- In progress:
  - m_score 4 lower-bound query still open
  - Resume bullet 4 (dashboard and memo) not reviewed
  - Power BI CSV exports for Step 7 not done yet
- Blocked (and why): none
- Key numbers found:
  - Repeat rate by first-order bucket: 3.03 / 2.42 / 2.40 / 2.66%; all late combined 2.52% (160 of 6,352), about 0.5 points below on time
  - Delivery hurts reviews a lot (4.29 to 1.70) but repeat rate only a little (about 3.0% to 2.5%)
  - Worst 3 states by late %: AL 21.46%, MA 17.53%, SE 15.36% (4.0% of late orders, 1.9% of revenue)
  - RJ: 12.14% late, 22.89% of all late orders, 13.29% of revenue (priority target for the memo)
  - SP: 4.50% late but 27.82% of all late orders
- Next session first task: Wed 16 Dec - Step 8: Welch's t-test in Python on late vs on-time review scores, effect size and 95% confidence interval

### Wed 16 Dec 2026 - Day 17 - Step 8: Statistical check
- Hours spent: 3
- Done:
  - Loaded order_delivery into pandas; counts matched SQL (96,203 / 96,203 / 6,531 / 95,560)
  - Group summaries, Welch's t-test, manual 95% CI, Cohen's d (manual t matched scipy)
  - Mann-Whitney U with common-language effect size and medians
  - Two-proportion z-test, CI and Cohen's h on the repeat-rate gap
  - Markdown conclusion cell written
  - Decisions 87-94 logged
- In progress:
  - m_score 4 lower-bound check
  - Resume bullet 4 (dashboard and memo) not reviewed
  - Power BI CSV exports for Step 7 not done
- Blocked (and why): none
- Key numbers found:
  - Late 6,378 orders, mean 2.271, SD 1.572; on time 89,182, mean 4.291, SD 1.148
  - Mean difference -2.020, 95% CI [-2.059, -1.981], t = -100.75, df 6,873, p < 0.001, d = -1.710
  - Mann-Whitney U = 102,960,469, p < 0.001; P(late scores higher) = 0.181; medians 1 vs 5
  - Repeat rate 2.52% vs 3.03%, gap -0.51 points, CI [-0.91, -0.11], z = -2.31, p = 0.0209, h = -0.031
  - Estimate: about 32 extra repeat customers if the whole gap were caused by lateness (range about 7 to 58)
- Next session first task: Thu 17 Dec - Step 9a: export Step 7 tables to data/processed/, then Power BI basics

### Thu 17 Dec 2026 - Day 18 - Step 9a: Power BI exports and first visuals
- Hours spent: 3
- Done:
  - Exported and checked fact_orders.csv (96,204 lines), repeat_by_first_bucket.csv (5 lines), state_delivery.csv (28 lines); cohort_retention.csv re-checked (120 lines, 7 columns)
  - Loaded fact_orders into Power BI (96,203 rows); column types OK
  - Measures: Orders, Total Revenue, AOV, Orders Display
  - Cards: Total Revenue, Orders 96,203, AOV 137.00; monthly revenue line chart (Jan 2017 - Aug 2018)
  - Reconciled Nov 2017: gap of 117.30 explained by 1 excluded order; all 8 excluded orders total 1,249.18
  - Decisions 95-100 logged
- In progress:
  - sql/07_powerbi_exports.sql (6 queries to paste, then push with the 3 new CSVs)
  - .pbix not saved yet (title bar said "Untitled")
  - Other CSVs not loaded into Power BI; no relationships built yet
  - m_score 4 lower-bound check; resume bullet 4 not reviewed
- Blocked (and why): none (fixed: Count Distinct missing because order_id was in Categories; circular dependency from a messy formula bar)
- Key numbers found:
  - fact_orders checksums: 96,203 orders, revenue 13,179,777.95, AOV 137.00, 6,531 late, 95,560 reviewed, avg review 4.16
  - Power BI Nov 2017 revenue 987,648.07 vs SQL 987,765.37 (117.30 = 1 excluded order)
- Next session first task: Fri 18 Dec - Step 9b: save .pbix, load the other CSVs, Model view, build Page 1

### Fri 18 Dec 2026 - Day 19 - Step 9b: Power BI Page 1 (Executive Summary)
- Hours spent: 4
- Done:
  - Exports: fact_items.csv (109,872 rows), fact_payments.csv (98,380 rows); rfm_segments.csv loaded (93,104 rows)
  - Model: 3 relationships (fact_items, fact_payments, dim_date to fact_orders); deleted 3 auto-created ones
  - dim_date (608 days) created, related, marked as date table
  - Measures: Avg Review Score, Late Delivery %, Repeat Customer %, Category Revenue, Payment Value, Revenue Last Month, MoM Growth %
  - Page 1: 6 KPI cards, revenue line, top 10 categories, top 10 states, payment donut, state and date slicers; all reconciled to SQL
  - Decisions 101-112 logged
- In progress:
  - MoM growth is not yet shown on the line chart
  - Temporary MoM check table: delete it
  - Decision 100 (recheck decision 18); m_score 4 lower-bound check; resume bullet 4 not reviewed
- Blocked (and why): none (fixed: review_score loaded as Text; selected bar filtered the temp card; MoM table built on the wrong date column)
- Key numbers found:
  - Avg review 4.16; late 6.79%; repeat customer 3.00%; payment value 15,374,496.52
  - Top categories: health_beauty 1,229,557.50; watches_gifts 1,163,187.91; bed_bath_table 1,022,955.77
  - Top states: SP 5,054,516.95; RJ 1,751,433.85; MG 1,548,206.88
  - Nov to Dec 2017 revenue 1,713,681.26
- Next session first task: Sat 19 Dec - Step 9c: Page 2 (cohort heatmap matrix, retention curve, RFM segments, one-time vs repeat card)

### Sat 19 Dec 2026 - Day 20 - Step 9c: Power BI Page 2 (Customer and Retention)
- Hours spent: 3
- Done:
  - cohort_retention checked in Power BI (119 rows, types OK, no relationships)
  - Cohort heatmap matrix (plain cohort_month, gradient 0 to 0.75, empty cells not coloured)
  - Avg Retention % measure and line chart, M1 to M6, 14 mature cohorts
  - RFM measures: Segment Customers, Segment Revenue, Customer Share %, Revenue Share %, Avg Spend per Customer, Suggested Action, One-time Customer %
  - Bar chart (customer share vs revenue share), segment table with actions, Repeat and One-time cards
  - All numbers reconciled to SQL; .pbix saved
  - Decisions 113-119 logged
- In progress:
  - Line smoothing still on (cosmetic, polish on 23 Dec)
  - Page 2 layout polish (23 Dec)
  - Page 3 not started
- Blocked (and why): none (fixed: date hierarchy in Rows, filter not applied, sort axis menu hard to find)
- Key numbers found:
  - Avg retention M1 0.48%, M2 0.36%, M3 0.26%, M4 0.29%, M5 0.24%, M6 0.23% (Power BI = SQL)
  - One-time customers 97.00%, repeat 3.00%
  - RFM totals 93,104 customers, 13,181,027.13 revenue (includes the 8 orders with no delivery date)
  - Avg spend per customer: New - High Value 267.06, Lost 110.31, At Risk - High Value 304.23
- Next session first task: Mon 21 Dec - Step 9d: Page 3, start with review score by delay bucket

### Sun 20 Dec 2026 - Day 21 - Step 9d: Power BI Page 3 (Delivery and Seller Performance)
- Hours spent: 3
- Done:
  - Review by delay bucket, repeat rate by first-order bucket, late % by state (top 10), 2 delivery cards (actual vs estimated days)
  - Export 7 seller_summary.csv (625 sellers, 626 lines); Top 10 and Bottom 10 seller tables
  - All Page 3 numbers reconciled to SQL or pandas; decisions 120-126 logged
  - Week 3 checkpoint passed
- In progress:
  - Layout polish for all 3 pages (dashboard polish step)
- Blocked (and why): none (fixed: Bottom 10 table filter was on seller_state instead of seller_short)
- Key numbers found:
  - Review by bucket 4.29 / 3.29 / 2.10 / 1.70; repeat rate by first-order bucket 3.03 / 2.42 / 2.40 / 2.66%
  - Actual vs estimated delivery 12.5 vs 24.3 days
  - Top 10 sellers revenue 1,753,401.00 (about 13.3%); 9 of 10 in SP
  - Worst-reviewed seller (30+ orders): 1ca7077d, 2.39
- Next session first task: Mon 21 Dec - Extension A, free-shipping A/B simulation


### Mon 21 Dec 2026 - Day 22 - Extension A: Free-shipping A/B simulation
- Hours spent: 2
- Done:
  - 180-day later-day repeat rate baseline from clean_orders
  - Sample size and run time for 10%, 20% and 30% relative lifts (statsmodels)
  - Simulated experiment, two-proportion z-test, 95% CI, power check
  - Guardrails, freight cost estimate and conclusion, labelled SIMULATION
- In progress:
  - Dashboard layout polish (23 Dec)
  - Open gaps: decision 100, m_score 4 check, resume bullet 4, MoM on Page 1 chart, delete temp MoM table, README notes
- Blocked (and why): none
- Key numbers found:
  - Eligible customers 55,778; 180-day repeat 3.12% (1,742); later-day only 1.98% (1,107)
  - n per group: 81,274 (10% lift), 21,233 (20%), 9,834 (30%)
  - Total run time: 33.1 / 13.1 / 9.3 months
  - SIMULATED: control 1.92%, treatment 2.45%, diff 0.53 points, 95% CI [0.25, 0.81], z = 3.72, p = 0.0002, power 79.8%
- Next session first task: Tue 22 Dec - Extension B, RFM on Online Retail II

### Tue 22 Dec 2026 - Day 23 - Extension B: RFM on Online Retail II
- Hours spent: 2
- Done:
  - Loaded both sheets, checked and removed the Dec 2010 overlap
  - Cleaned in logged steps; built RFM and 7 segments
  - Compared segment shape and revenue concentration with Olist; chart and conclusion
  - Restart and Run All: totals match
- In progress: none for Extension B
- Blocked (and why): none
- Key numbers found:
  - 5,839 customers, 36,415 invoices, revenue 16,575,833.85 (GBP)
  - Repeat customers 72.4% (Olist 3.00%)
  - Champions + Loyal = 96.7% of revenue (Olist 5.51%)
  - Top 20% of spenders = 76.6% of revenue (Olist 56.6%)
- Next session first task: Wed 23 Dec - dashboard polish, screenshots, screen recording

### Wed 23 Dec 2026 - Day 24 - Step 9: Dashboard polish
- Hours spent: 3
- Done:
  - Backup of .pbix saved outside the repo
  - Page 1: MoM growth in tooltip, new layout, title, data labels, all 10 categories and states
  - Page 2: new layout, title, readable heatmap, renamed headers
  - Page 3: new layout, title, renamed headers, both seller tables show 10 rows
- To confirm:
  - git push succeeded, with 3 screenshots in dashboard/screenshots/
  - Page 2 retention line reads month 1 to 6
  - Page 3 state chart shows all 10 states
  - Temporary MoM table deleted; Category Revenue home table is fact_items
- In progress:
  - 2-minute screen recording (moved to 26 Dec)
- Blocked: none
- Still open: decision 100; resume bullet 4; README notes
- Next session first task: Thu 24 Dec - Step 10a, memo draft

### Thu 24 Dec 2026 - Day 25 - Step 10a: Business memo draft
- Hours spent: 2
- Done:
  - Memo draft (Word): summary, 3 findings, 3 recommendations, impact estimate, limitations, next steps
  - Added 4 rows to results_summary.md (impact estimates, High Value customer count)
  - Decisions 137-139 logged
- In progress:
  - Add charts and keep the memo to 2 pages
- Blocked (and why): none
- Key numbers found:
  - ESTIMATE (ceiling): review average +0.13 stars; about 32 extra repeat customers; about R$4,400 item revenue
- Next session first task: Fri 25 Dec - Step 10b: finalise memo, export reports/business_memo.pdf

### Fri 25 Dec 2026 - Day 26 - Step 10b: Final business memo
- Hours spent: 1
- Done:
  - memo_charts.py: review score by delay bucket and revenue share by state, both checked against the log
  - Replaced two dashboard screenshots with the new charts, removed the segment chart
  - Two-page Word version ready (business_memo_2charts.docx)
- To confirm:
  - reports/business_memo.pdf exported from Word and exactly 2 pages
  - Date and "Chart 2:" caption updated
  - Commit and push succeeded
- Blocked: none
- Still open: screen recording; decision 100; resume bullet 4; README notes
- Next session first task: Sat 26 Dec - README, then clean the repo