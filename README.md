# Olist E-commerce Growth Analytics

Where does revenue come from, do customers return, and how is late delivery
related to both? I analysed 96,000+ delivered orders (January 2017 to August 2018)
from Olist, a Brazilian online marketplace, using PostgreSQL, Python and Power BI.

## Key findings

- **Late orders get much lower reviews:** 2.27 stars on average, against 4.29 for
  orders delivered on time or early.
- **Very few customers return:** 3.00% (2,789 of 93,104) placed two or more
  delivered orders.
- **Revenue is concentrated:** São Paulo, Rio de Janeiro and Minas Gerais bring
  63.40% of item revenue.

These are associations from historical data, not proof of cause.

[Read the 2-page business memo](reports/business_memo.pdf)

## Dashboard

### Executive summary
![Executive summary page](dashboard/screenshots/page1_executive_summary.png)

### Customers and retention
![Customer and retention page](dashboard/screenshots/page2_customer_retention.png)

### Delivery and sellers
![Delivery and seller performance page](dashboard/screenshots/page3_delivery_seller.png)

Note: state and date slicers apply to Page 1. Several visuals on Pages 2 and 3
use separate summary tables and are not filtered by them.

## Data

- **Main:** [Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce),
  licensed CC BY-NC-SA 4.0. The files in `data/processed/` are derived from it
  and shared under the same licence.
- **Extension:** Chen, D. (2012). [Online Retail II](https://doi.org/10.24432/C5CG6D),
  UCI Machine Learning Repository, licensed CC BY 4.0.

Raw files are not included in this repo.

![ER diagram](docs/er_diagram.png)

## Approach

1. [Schema](sql/01_schema.sql) and [Python loader](python/load_data.py) for 9 tables
2. [Cleaning views](sql/02_cleaning.sql)
3. [KPI queries](sql/03_kpi_queries.sql)
4. [Cohort retention](sql/04_cohort_retention.sql)
5. [RFM segmentation](sql/05_rfm_segmentation.sql)
6. [Delivery analysis](sql/06_delivery_analysis.sql)
7. [Statistical tests](python/stats_tests.ipynb)
8. [Power BI exports](sql/07_powerbi_exports.sql) and a 3-page dashboard

Extensions: a [simulated A/B test](python/ab_simulation.ipynb) and
[RFM on Online Retail II](python/online_retail_rfm.ipynb).

## Data cleaning

| Issue | Size | Decision |
|---|---|---|
| `customer_id` changes with every order | 99,441 IDs, 96,096 people | Use `customer_unique_id` |
| Orders with several reviews | 547 orders | Keep the latest review |
| Orders with several payment rows | 2,961 orders | Sum per order before joining |
| Items with no English category | 1,627 items | LEFT JOIN with a fallback name |
| Delivered orders with no delivery date | 8 in the analysis window | Keep for revenue, exclude from delivery analysis |

Full list: [decisions log](docs/decisions_log.md).

## Key definitions

- **Revenue:** item price for delivered orders, freight excluded.
- **Repeat customer:** 2 or more delivered orders.
- **Late:** delivered after the estimated date.

Full list: [KPI definitions](docs/kpi_definitions.md).

## Limitations

- Results are associations. Seller, product and region were not controlled for.
- The data covers 2017 to 2018.
- Dashboard delivery and revenue pages use 96,203 orders; the full
  delivered population is 96,211.
- The A/B test is a simulation, not a real experiment.

## How to reproduce

You need Python, PostgreSQL with pgAdmin, and Power BI Desktop (Windows).

1. Clone the repo and install the libraries:

   ```
   python -m venv venv
   venv\Scripts\activate
   pip install -r requirements.txt
   ```

2. Download the Olist CSVs and put all 9 in `data/raw/`.
3. In pgAdmin, create a database called `olist` and run `sql/01_schema.sql`.
4. Copy `.env.example` to `.env` and enter your database details.
5. Load the data: `python python/load_data.py`
6. In pgAdmin, run the SQL files `02` to `07` in order.
7. Open the notebooks in `python/` and run all cells. For Online Retail II,
   first put `online_retail_II.xlsx` in `data/raw/`.
8. Open `dashboard/olist_dashboard.pbix` to view the dashboard.