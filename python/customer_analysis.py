"""
customer_analysis.py
====================
Phase 4 (Part 2): Customer segmentation (RFM-style using Previous Purchases),
age-group demographics, gender & subscription analysis, geographic revenue,
purchase frequency breakdown, and estimated annual Customer Lifetime Value (CLV).

Usage:
    python python/customer_analysis.py
"""

from pathlib import Path
import pandas as pd

PROJECT_ROOT = Path(__file__).resolve().parent.parent
CLEANED_CSV = PROJECT_ROOT / "data" / "processed" / "cleaned_customer_data.csv"

FREQUENCY_MULTIPLIERS = {
    "Weekly": 52,
    "Bi-Weekly": 26,
    "Fortnightly": 26,
    "Monthly": 12,
    "Quarterly": 4,
    "Every 3 Months": 4,
    "Annually": 1,
}


def load_data(filepath: Path = CLEANED_CSV) -> pd.DataFrame:
    """Load the cleaned dataset."""
    if not filepath.exists():
        raise FileNotFoundError(
            f"Cleaned dataset not found: {filepath}. Run python/data_cleaning.py first."
        )
    return pd.read_csv(filepath)


def add_customer_segments(df: pd.DataFrame) -> pd.DataFrame:
    """Append Age Group, RFM Segment, and Annual Frequency Multiplier columns."""
    df = df.copy()
    df["Age Group"] = pd.cut(
        df["Age"],
        bins=[17, 25, 35, 45, 55, 65, 120],
        labels=["18-25", "26-35", "36-45", "46-55", "56-65", "66+"],
    )
    df["RFM Segment"] = pd.cut(
        df["Previous Purchases"],
        bins=[0, 9, 19, 34, 1000],
        labels=["New", "At-Risk", "Loyal", "Champion"],
    )
    df["Annual Visits Est"] = df["Frequency of Purchases"].map(FREQUENCY_MULTIPLIERS).fillna(0).astype(int)
    df["Est Annual Spend"] = df["Purchase Amount (USD)"] * df["Annual Visits Est"]
    return df


def run_customer_analysis(df: pd.DataFrame | None = None) -> dict[str, pd.DataFrame]:
    """Execute customer segmentation, CLV estimation, and location analysis."""
    if df is None:
        df = load_data()
    df = add_customer_segments(df)
    total_rev = df["Purchase Amount (USD)"].sum()

    print("=" * 64)
    print("CUSTOMER SEGMENTATION & BEHAVIOUR ANALYSIS")
    print("=" * 64)

    rfm = (
        df.groupby("RFM Segment", observed=False, as_index=False)
        .agg(
            customers=("Customer ID", "count"),
            revenue_usd=("Purchase Amount (USD)", "sum"),
            aov_usd=("Purchase Amount (USD)", "mean"),
            avg_prev_purchases=("Previous Purchases", "mean"),
            avg_rating=("Review Rating", "mean"),
        )
        .sort_values("revenue_usd", ascending=False)
    )
    rfm["pct_customers"] = (rfm["customers"] / len(df) * 100).round(2)
    rfm["pct_revenue"] = (rfm["revenue_usd"] / total_rev * 100).round(2)
    rfm[["aov_usd", "avg_prev_purchases", "avg_rating"]] = rfm[
        ["aov_usd", "avg_prev_purchases", "avg_rating"]
    ].round(2)
    print("\n--- RFM-Style Segmentation (Previous Purchases Proxy) ---")
    print(rfm.to_string(index=False))

    age_summary = (
        df.groupby("Age Group", observed=False, as_index=False)
        .agg(
            customers=("Customer ID", "count"),
            revenue_usd=("Purchase Amount (USD)", "sum"),
            aov_usd=("Purchase Amount (USD)", "mean"),
            avg_rating=("Review Rating", "mean"),
        )
    )
    age_summary[["aov_usd", "avg_rating"]] = age_summary[["aov_usd", "avg_rating"]].round(2)
    print("\n--- Age Group Spending ---")
    print(age_summary.to_string(index=False))

    clv = (
        df.groupby("Frequency of Purchases", as_index=False)
        .agg(
            customers=("Customer ID", "count"),
            revenue_usd=("Purchase Amount (USD)", "sum"),
            aov_usd=("Purchase Amount (USD)", "mean"),
            annual_mult=("Annual Visits Est", "first"),
        )
    )
    clv["est_annual_clv_usd"] = (clv["aov_usd"] * clv["annual_mult"]).round(2)
    clv["aov_usd"] = clv["aov_usd"].round(2)
    clv = clv.sort_values("est_annual_clv_usd", ascending=False)
    print("\n--- Purchase Frequency & Estimated Annual CLV ---")
    print(clv.to_string(index=False))

    locations = (
        df.groupby("Location", as_index=False)
        .agg(
            orders=("Customer ID", "count"),
            revenue_usd=("Purchase Amount (USD)", "sum"),
            aov_usd=("Purchase Amount (USD)", "mean"),
        )
        .sort_values("revenue_usd", ascending=False)
        .head(10)
    )
    locations["aov_usd"] = locations["aov_usd"].round(2)
    print("\n--- Top 10 Locations by Revenue ---")
    print(locations.to_string(index=False))

    gender_cat = pd.crosstab(df["Gender"], df["Category"], values=df["Purchase Amount (USD)"], aggfunc="sum").round(2)
    print("\n--- Gender x Category Revenue (USD) ---")
    print(gender_cat.to_string())

    return {
        "rfm": rfm,
        "age_group": age_summary,
        "clv": clv,
        "locations": locations,
        "gender_category": gender_cat,
    }


if __name__ == "__main__":
    run_customer_analysis()
