import pandas as pd
from pathlib import Path

# Show all columns when printing, so nothing is hidden by "..."
pd.set_option("display.max_columns", None)
pd.set_option("display.width", 200)

raw_folder = Path("data/raw")
sample_lines = ["# Sample rows (first 5 rows of each table)\n"]

# Loop over every CSV in data/raw, in alphabetical order
for csv_file in sorted(raw_folder.glob("*.csv")):
    df = pd.read_csv(csv_file)

    print("=" * 70)
    print(csv_file.name)
    print("Shape (rows, columns):", df.shape)
    nulls = df.isnull().sum()
    print("Columns with nulls:")
    print(nulls[nulls > 0] if nulls.sum() > 0 else "none")
    print()

    # Collect the first 5 rows for sample_rows.md
    sample_lines.append(f"\n## {csv_file.name}  ({df.shape[0]} rows)\n")
    sample_lines.append(df.head().to_string(index=False))
    sample_lines.append("\n")

# Write the samples file into docs/
Path("docs/sample_rows.md").write_text("\n".join(sample_lines), encoding="utf-8")
print("Saved docs/sample_rows.md")