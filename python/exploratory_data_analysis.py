"""
exploratory_data_analysis.py
============================
Phase 4 (Part 1): Generates descriptive statistics and grouped summaries
across products, categories, seasons, demographics, payment methods,
shipping types, discounts, and review ratings.

Usage:
    python python/exploratory_data_analysis.py
"""

from pathlib import Path
import pandas as pd

PROJECT_ROOT = Path(__file__).resolve().parent.parent
CLEANED_CSV = PROJECT_ROOT / "data" / "processed" / "cleaned_customer_data.csv"


def load_cleaned_data(filepath: Path = CLEANED_CSV) -> pd.DataFrame:
    """Load the cleaned customer purchase dataset."""
    if not filepath.exists():
        raise FileNotFoundError(
            f"Cleaned dataset not found: {filepath}. Run python/data_cleaning.py first."
        )
    return pd.read_csv(filepath)


def summarize_dimension(df: pd.DataFrame, col: str) -> pd.DataFrame:
    """Compute orders, revenue, share %, AOV, and average rating grouped by `col`."""
    total_orders = len(df)
    total_revenue = df["Purchase Amount (USD)"].sum()
    summary = (
        df.groupby(col, as_index=False)
        .agg(
            orders=("Customer ID", "count"),
            revenue_usd=("Purchase Amount (USD)", "sum"),
            aov_usd=("Purchase Amount (USD)", "mean"),
            avg_rating=("Review Rating", "mean"),
        )
        .sort_values("revenue_usd", ascending=False)
    )
    summary["pct_orders"] = (summary["orders"] / total_orders * 100).round(2)
    summary["pct_revenue"] = (summary["revenue_usd"] / total_revenue * 100).round(2)
    summary["aov_usd"] = summary["aov_usd"].round(2)
    summary["avg_rating"] = summary["avg_rating"].round(2)
    return summary


def run_eda(df: pd.DataFrame | None = None) -> dict[str, pd.DataFrame]:
    """Run exploratory data analysis and print formatted tables."""
    if df is None:
        df = load_cleaned_data()

    print("=" * 64)
    print("EXPLORATORY DATA ANALYSIS (EDA)")
    print("=" * 64)
    print(f"Dataset shape  : {df.shape[0]:,} rows x {df.shape[1]} columns")
    print(f"Total revenue  : ${df['Purchase Amount (USD)'].sum():,.2f}")
    print(f"Average order  : ${df['Purchase Amount (USD)'].mean():.2f}")
    print(f"Median order   : ${df['Purchase Amount (USD)'].median():.2f}")
    print(f"Average rating : {df['Review Rating'].mean():.2f} / 5.00")

    print("\n--- Descriptive Statistics (Numeric Columns) ---")
    print(df[["Age", "Purchase Amount (USD)", "Review Rating", "Previous Purchases"]].describe().round(2).to_string())

    dimensions = [
        "Category",
        "Season",
        "Gender",
        "Subscription Status",
        "Discount Applied",
        "Payment Method",
        "Shipping Type",
        "Size",
    ]
    results = {}
    for col in dimensions:
        table = summarize_dimension(df, col)
        results[col] = table
        print(f"\n--- Breakdown by {col} ---")
        print(table.to_string(index=False))

    print("\n--- Top 10 Items by Order Count ---")
    top_items = (
        df.groupby(["Item Purchased", "Category"], as_index=False)
        .agg(
            orders=("Customer ID", "count"),
            revenue_usd=("Purchase Amount (USD)", "sum"),
            avg_price=("Purchase Amount (USD)", "mean"),
        )
        .sort_values(["orders", "revenue_usd"], ascending=[False, False])
        .head(10)
    )
    top_items["avg_price"] = top_items["avg_price"].round(2)
    print(top_items.to_string(index=False))
    results["Top Items"] = top_items

    print("\n--- Structural Check: Gender x Subscription x Discount ---")
    cross = pd.crosstab(df["Gender"], [df["Subscription Status"], df["Discount Applied"]])
    print(cross.to_string())

    return results


if __name__ == "__main__":
    run_eda()
