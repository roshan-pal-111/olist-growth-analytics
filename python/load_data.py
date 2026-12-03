# python/load_data.py
# Loads the 9 Olist CSVs into the PostgreSQL database 'olist'.
# Safe to re-run: it empties the tables first, then reloads them.

import os
from pathlib import Path

import pandas as pd
from dotenv import load_dotenv
from sqlalchemy import create_engine, text

# ---------- 1. Paths ----------
# Path(__file__) is this script. .parent.parent goes up to the repo root,
# so the script works no matter which folder you run it from.
REPO_ROOT = Path(__file__).resolve().parent.parent
RAW_DIR = REPO_ROOT / "data" / "raw"

# ---------- 2. Read credentials from .env ----------
load_dotenv(REPO_ROOT / ".env")

db_user = os.getenv("DB_USER")
db_password = os.getenv("DB_PASSWORD")
db_host = os.getenv("DB_HOST")
db_port = os.getenv("DB_PORT")
db_name = os.getenv("DB_NAME")

# ---------- 3. Create the engine ----------
# The engine is the "phone line" to PostgreSQL. Nothing is sent until we use it.
engine = create_engine(
    f"postgresql+psycopg2://{db_user}:{db_password}@{db_host}:{db_port}/{db_name}"
)

# ---------- 4. What to load, in order ----------
# Each entry: (table name, csv file, date columns to parse, integer columns)
# Parents first: the child tables point to these through foreign keys.
PARENT_TABLES = [
    ("customers",            "olist_customers_dataset.csv",         [], []),
    ("category_translation", "product_category_name_translation.csv", [], []),
    ("sellers",              "olist_sellers_dataset.csv",           [], []),
    ("products",             "olist_products_dataset.csv",          [],
        # these have blanks in the CSV, so pandas reads them as decimals (40.0).
        # "Int64" (capital I) is pandas' integer type that allows missing values.
        ["product_name_lenght", "product_description_lenght", "product_photos_qty"]),
    ("geolocation",          "olist_geolocation_dataset.csv",       [], []),
]

# Children next. Order matters: orders first, because the other three point to it.
CHILD_TABLES = [
    ("orders", "olist_orders_dataset.csv",
        ["order_purchase_timestamp", "order_approved_at",
         "order_delivered_carrier_date", "order_delivered_customer_date",
         "order_estimated_delivery_date"], []),
    ("order_items", "olist_order_items_dataset.csv",
        ["shipping_limit_date"], []),
    ("order_payments", "olist_order_payments_dataset.csv", [], []),
    ("order_reviews", "olist_order_reviews_dataset.csv",
        ["review_creation_date", "review_answer_timestamp"], []),
]

# ---------- 5. Helper: empty every table ----------
def empty_all_tables():
    # One TRUNCATE for all tables, so the foreign keys between them don't block it.
    with engine.begin() as conn:   # begin() = run inside a transaction, commit at the end
        conn.execute(text(
            "TRUNCATE TABLE order_reviews, order_payments, order_items, orders, "
            "geolocation, sellers, products, customers, category_translation CASCADE"
        ))
    print("All tables emptied.")

# ---------- 6. Helper: load one CSV into one table ----------
def load_table(table, csv_name, date_cols, int_cols):
    df = pd.read_csv(RAW_DIR / csv_name, parse_dates=date_cols)
    for col in int_cols:
        df[col] = df[col].astype("Int64")
    df.to_sql(
        table, engine,
        if_exists="append",   # add rows to MY table; never let pandas recreate it
        index=False,          # don't write the pandas row numbers as a column
        chunksize=5000,       # send 5,000 rows at a time
        method="multi",       # many rows per INSERT: much faster for geolocation
    )
    print(f"{table}: loaded {len(df):,} rows from CSV")

    # ---------- 7. Helper: verify row counts ----------
def verify_counts():
    print("\nTable | CSV rows | DB rows | Result")
    all_ok = True
    for table, csv_name, date_cols, int_cols in PARENT_TABLES + CHILD_TABLES:
        # Count CSV rows (only the first column is read, to keep it fast)
        csv_rows = len(pd.read_csv(RAW_DIR / csv_name, usecols=[0]))
        # Count rows that actually landed in PostgreSQL
        with engine.connect() as conn:
            db_rows = conn.execute(text(f"SELECT COUNT(*) FROM {table}")).scalar()
        ok = csv_rows == db_rows
        all_ok = all_ok and ok
        print(f"{table} | {csv_rows:,} | {db_rows:,} | {'PASS' if ok else 'FAIL'}")
    print("\nALL COUNTS MATCH" if all_ok else "\nMISMATCH FOUND - investigate")

# ---------- 8. Run ----------
if __name__ == "__main__":
    empty_all_tables()
    for table, csv_name, date_cols, int_cols in PARENT_TABLES + CHILD_TABLES:
        load_table(table, csv_name, date_cols, int_cols)
    verify_counts()