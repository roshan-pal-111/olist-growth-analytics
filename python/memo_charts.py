# memo_charts.py
# Charts for the business memo. Run from the repo root:
#   python python/memo_charts.py

import os
import pandas as pd
import matplotlib.pyplot as plt

# One row per delivered order with a delivery date
orders = pd.read_csv("data/processed/fact_orders.csv")

# --- Chart: average review score by delay bucket ---
by_bucket = (
    orders.groupby(["bucket_order", "delay_bucket"])     # bucket_order keeps the right order
          .agg(orders=("order_id", "count"),
               reviewed=("review_score", "count"),       # count skips missing reviews
               avg_review=("review_score", "mean"))      # mean skips them too
          .reset_index()
)

# Check these numbers before using the chart
print(by_bucket.round(2))
print("Total orders:", by_bucket["orders"].sum())
print("Total reviewed:", by_bucket["reviewed"].sum())

# Wide and short, to save space on the page
fig, ax = plt.subplots(figsize=(6.3, 2.3))

# Grey for on time, one "bad" colour for all late buckets
colours = ["#8c8c8c", "#c0392b", "#c0392b", "#c0392b"]
bars = ax.bar(by_bucket["delay_bucket"], by_bucket["avg_review"], color=colours)

ax.bar_label(bars, fmt="%.2f", fontsize=8)               # value on top of each bar
ax.set_ylim(0, 5)                                        # start at 0 so bars are honest
ax.set_title("Average review score (out of 5) falls as delay grows", fontsize=10)
ax.tick_params(labelsize=8)
ax.spines[["top", "right"]].set_visible(False)

os.makedirs("reports", exist_ok=True)
fig.tight_layout()
fig.savefig("reports/chart_review_by_delay.png", dpi=300)  # sharp enough for print
print("Saved reports/chart_review_by_delay.png")

# --- Chart: revenue share by customer state (top 10) ---
# fact_orders is one row per order, so summing items_revenue cannot double count
state_revenue = orders.groupby("customer_state")["items_revenue"].sum()

# Share of ALL revenue, so work it out before keeping only the top 10
state_share = 100 * state_revenue / state_revenue.sum()
top10 = state_share.sort_values(ascending=False).head(10)

print(state_revenue.loc[top10.index].round(2))
print(top10.round(2))
print("Top 3 combined share:", round(top10.head(3).sum(), 2))

fig, ax = plt.subplots(figsize=(6.3, 2.3))

# Blue for the three states named in the finding, grey for the rest
colours = ["#1f4e79"] * 3 + ["#b0b0b0"] * 7
bars = ax.bar(top10.index, top10.values, color=colours)

ax.bar_label(bars, fmt="%.1f%%", fontsize=8)
ax.set_ylim(0, top10.max() * 1.15)                       # room for the top label
ax.set_title("Share of revenue by customer state, top 10 (%)", fontsize=10)
ax.tick_params(labelsize=8)
ax.spines[["top", "right"]].set_visible(False)

fig.tight_layout()
fig.savefig("reports/chart_revenue_by_state.png", dpi=300)
print("Saved reports/chart_revenue_by_state.png")
