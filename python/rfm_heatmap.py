import pandas as pd
import seaborn as sns
import matplotlib.pyplot as plt

# Read the exported file (the same one Power BI will use)
df = pd.read_csv("data/processed/rfm_segments.csv")

# Keep one-time buyers only (f_bucket = 1)
f1 = df[df["f_bucket"] == 1]

# Grid 1: number of customers per R x M cell
counts = f1.pivot_table(index="r_score", columns="m_score",
                        values="customer_unique_id", aggfunc="count")

# Grid 2: share of TOTAL revenue (all customers) per R x M cell
total_revenue = df["monetary"].sum()
rev_share = (f1.pivot_table(index="r_score", columns="m_score",
                            values="monetary", aggfunc="sum")
             / total_revenue * 100)

fig, axes = plt.subplots(1, 2, figsize=(13, 5))

sns.heatmap(counts, annot=True, fmt=",.0f", cmap="Blues", ax=axes[0])
axes[0].set_title("One-time customers: count by R x M")

sns.heatmap(rev_share, annot=True, fmt=".1f", cmap="Oranges", ax=axes[1])
axes[1].set_title("One-time customers: % of total revenue by R x M")

for ax in axes:
    ax.invert_yaxis()          # puts r_score 5 (most recent) at the top
    ax.set_xlabel("m_score (5 = highest spend)")
    ax.set_ylabel("r_score (5 = most recent)")

plt.tight_layout()
plt.savefig("docs/rfm_sanity_heatmap.png", dpi=150)
plt.show()