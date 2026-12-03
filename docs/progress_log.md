# Progress Log - Olist E-commerce Growth Analytics

Project window: Mon 30 Nov 2026 to Sun 27 Dec 2026
Update this file at the end of EVERY session and re-upload it to the Claude Project
(replace the old version, do not keep two copies).

---

## Current status (keep this block updated)

- Current week: 1
- Current step: Step 1b done
- Next planned task: Fri 4 Dec, Step 1c and 2a.
- Overall: started

---

## Session entries (newest at the top)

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
