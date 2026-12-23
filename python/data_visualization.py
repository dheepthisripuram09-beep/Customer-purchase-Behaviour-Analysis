"""
data_visualization.py
=====================
Phase 4 (Part 3): Generates and saves 10 publication-ready charts to the
visualizations/ directory using Matplotlib and Seaborn.

Usage:
    python python/data_visualization.py
"""

from pathlib import Path
import matplotlib.pyplot as plt
import seaborn as sns
import pandas as pd

PROJECT_ROOT = Path(__file__).resolve().parent.parent
CLEANED_CSV = PROJECT_ROOT / "data" / "processed" / "cleaned_customer_data.csv"
VIZ_DIR = PROJECT_ROOT / "visualizations"

PALETTE = ["#2563EB", "#0D9488", "#F59E0B", "#EF4444", "#7C3AED", "#10B981"]


def setup_style() -> None:
    """Apply consistent visual styling across all saved figures."""
    plt.style.use("seaborn-v0_8-whitegrid")
    plt.rcParams.update(
        {
            "figure.dpi": 150,
            "savefig.dpi": 150,
            "axes.titlesize": 14,
            "axes.titleweight": "bold",
            "axes.labelsize": 11,
            "font.family": "DejaVu Sans",
        }
    )


def save_fig(fig: plt.Figure, filename: str) -> Path:
    """Save figure to visualizations/ and close to free memory."""
    VIZ_DIR.mkdir(parents=True, exist_ok=True)
    path = VIZ_DIR / filename
    fig.tight_layout()
    fig.savefig(path, bbox_inches="tight")
    plt.close(fig)
    print(f"[SAVED] {path}")
    return path


def generate_all_charts(df: pd.DataFrame | None = None) -> list[Path]:
    """Build and export all portfolio charts."""
    setup_style()
    if df is None:
        df = pd.read_csv(CLEANED_CSV)

    saved = []

    # 1. Category Revenue & Orders
    cat = df.groupby("Category", as_index=False).agg(
        orders=("Customer ID", "count"),
        revenue=("Purchase Amount (USD)", "sum"),
    ).sort_values("revenue", ascending=False)
    fig, axes = plt.subplots(1, 2, figsize=(12, 5))
    sns.barplot(data=cat, x="Category", y="revenue", palette=PALETTE[:4], ax=axes[0])
    axes[0].set_title("Total Revenue by Category (USD)")
    axes[0].set_ylabel("Revenue (USD)")
    for container in axes[0].containers:
        axes[0].bar_label(container, fmt="${:,.0f}", padding=3)
    sns.barplot(data=cat, x="Category", y="orders", palette=PALETTE[:4], ax=axes[1])
    axes[1].set_title("Order Volume by Category")
    axes[1].set_ylabel("Orders")
    for container in axes[1].containers:
        axes[1].bar_label(container, fmt="{:,.0f}", padding=3)
    saved.append(save_fig(fig, "category_analysis.png"))

    # 2. Gender Analysis
    gen = df.groupby("Gender", as_index=False).agg(
        orders=("Customer ID", "count"),
        revenue=("Purchase Amount (USD)", "sum"),
    ).sort_values("revenue", ascending=False)
    fig, axes = plt.subplots(1, 2, figsize=(11, 5))
    sns.barplot(data=gen, x="Gender", y="orders", palette=["#2563EB", "#EC4899"], ax=axes[0])
    axes[0].set_title("Orders by Gender")
    for c in axes[0].containers:
        axes[0].bar_label(c, fmt="{:,.0f}", padding=3)
    sns.barplot(data=gen, x="Gender", y="revenue", palette=["#2563EB", "#EC4899"], ax=axes[1])
    axes[1].set_title("Revenue by Gender (USD)")
    for c in axes[1].containers:
        axes[1].bar_label(c, fmt="${:,.0f}", padding=3)
    saved.append(save_fig(fig, "gender_analysis.png"))

    # 3. Seasonal Revenue by Category
    sc = df.groupby(["Season", "Category"], as_index=False)["Purchase Amount (USD)"].sum()
    fig, ax = plt.subplots(figsize=(11, 6))
    sns.barplot(data=sc, x="Season", y="Purchase Amount (USD)", hue="Category",
                order=["Spring", "Summer", "Fall", "Winter"], palette=PALETTE[:4], ax=ax)
    ax.set_title("Revenue by Season and Category (USD)")
    ax.set_ylabel("Revenue (USD)")
    saved.append(save_fig(fig, "seasonal_analysis.png"))

    # 4. Payment Method Distribution
    pay = df["Payment Method"].value_counts()
    fig, ax = plt.subplots(figsize=(8, 6))
    ax.pie(pay.values, labels=pay.index, autopct="%1.1f%%", colors=PALETTE, startangle=90)
    ax.set_title("Payment Method Distribution")
    saved.append(save_fig(fig, "payment_analysis.png"))

    # 5. Customer Spending Distribution
    fig, ax = plt.subplots(figsize=(10, 6))
    sns.histplot(df["Purchase Amount (USD)"], bins=20, kde=True, color="#2563EB", ax=ax)
    mean_val = df["Purchase Amount (USD)"].mean()
    ax.axvline(mean_val, color="#EF4444", linestyle="--", linewidth=2, label=f"Mean: ${mean_val:.2f}")
    ax.set_title("Distribution of Purchase Amounts (USD)")
    ax.set_xlabel("Purchase Amount (USD)")
    ax.legend()
    saved.append(save_fig(fig, "customer_spending.png"))

    # 6. RFM Segments
    rfm_labels = pd.cut(df["Previous Purchases"], bins=[0, 9, 19, 34, 1000],
                        labels=["New (1-9)", "At-Risk (10-19)", "Loyal (20-34)", "Champion (35+)"])
    rfm_counts = rfm_labels.value_counts().reindex(["Champion (35+)", "Loyal (20-34)", "At-Risk (10-19)", "New (1-9)"])
    fig, ax = plt.subplots(figsize=(9, 5))
    bars = ax.bar(rfm_counts.index, rfm_counts.values, color=["#0D9488", "#2563EB", "#F59E0B", "#EF4444"])
    ax.set_title("Customer Count by RFM Segment")
    ax.set_ylabel("Customers")
    ax.bar_label(bars, fmt="{:,.0f}", padding=3)
    saved.append(save_fig(fig, "rfm_segments.png"))

    # 7. Age Group Revenue
    age_grp = pd.cut(df["Age"], bins=[17, 25, 35, 45, 55, 65, 120],
                     labels=["18-25", "26-35", "36-45", "46-55", "56-65", "66+"])
    age_rev = df.groupby(age_grp, observed=False)["Purchase Amount (USD)"].sum()
    fig, ax = plt.subplots(figsize=(10, 5))
    bars = ax.bar(age_rev.index.astype(str), age_rev.values, color="#2563EB")
    ax.set_title("Total Revenue by Age Group (USD)")
    ax.set_ylabel("Revenue (USD)")
    ax.bar_label(bars, fmt="${:,.0f}", padding=3)
    saved.append(save_fig(fig, "age_analysis.png"))

    # 8. Top 10 Items by Order Count
    top_items = df["Item Purchased"].value_counts().head(10).sort_values()
    fig, ax = plt.subplots(figsize=(10, 6))
    bars = ax.barh(top_items.index, top_items.values, color="#0D9488")
    ax.set_title("Top 10 Most Purchased Items")
    ax.set_xlabel("Order Count")
    ax.bar_label(bars, fmt="{:,.0f}", padding=3)
    saved.append(save_fig(fig, "top_items.png"))

    # 9. Shipping Type Analysis
    ship = df["Shipping Type"].value_counts()
    fig, ax = plt.subplots(figsize=(10, 5))
    bars = ax.bar(ship.index, ship.values, color=PALETTE)
    ax.set_title("Orders by Shipping Type")
    ax.set_ylabel("Order Count")
    ax.bar_label(bars, fmt="{:,.0f}", padding=3)
    plt.xticks(rotation=15)
    saved.append(save_fig(fig, "shipping_analysis.png"))

    # 10. Subscription Status
    sub = df["Subscription Status"].value_counts()
    fig, ax = plt.subplots(figsize=(7, 6))
    ax.pie(sub.values, labels=sub.index, autopct="%1.1f%%", colors=["#94A3B8", "#10B981"], startangle=90)
    ax.set_title("Subscription Status Distribution")
    saved.append(save_fig(fig, "subscription_analysis.png"))

    return saved


if __name__ == "__main__":
    generate_all_charts()
