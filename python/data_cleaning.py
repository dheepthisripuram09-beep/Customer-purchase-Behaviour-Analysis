"""
data_cleaning.py
================
Phase 1: Loads the raw customer shopping dataset using relative paths,
performs data quality inspection, standardises types and whitespace,
checks structural anomalies, and exports the cleaned dataset to
data/processed/cleaned_customer_data.csv.

Usage:
    python python/data_cleaning.py
"""

from pathlib import Path
import pandas as pd
import numpy as np

PROJECT_ROOT = Path(__file__).resolve().parent.parent
RAW_CSV = PROJECT_ROOT / "data" / "raw" / "customer_shopping_data.csv"
PROCESSED_DIR = PROJECT_ROOT / "data" / "processed"
OUTPUT_CSV = PROCESSED_DIR / "cleaned_customer_data.csv"

CATEGORICAL_COLUMNS = [
    "Gender",
    "Category",
    "Size",
    "Season",
    "Subscription Status",
    "Payment Method",
    "Preferred Payment Method",
    "Shipping Type",
    "Discount Applied",
    "Promo Code Used",
    "Frequency of Purchases",
]

NUMERIC_COLUMNS = {
    "Customer ID": "int64",
    "Age": "int64",
    "Purchase Amount (USD)": "float64",
    "Review Rating": "float64",
    "Previous Purchases": "int64",
}


def load_raw_data(filepath: Path = RAW_CSV) -> pd.DataFrame:
    """Load the untouched raw CSV file into a pandas DataFrame."""
    if not filepath.exists():
        raise FileNotFoundError(f"Raw dataset not found at: {filepath}")
    df = pd.read_csv(filepath, encoding="utf-8-sig")
    print(f"[INFO] Loaded raw data: {df.shape[0]:,} rows x {df.shape[1]} columns")
    return df


def strip_whitespace(df: pd.DataFrame) -> pd.DataFrame:
    """Trim leading and trailing whitespace from column names and text fields."""
    df = df.copy()
    df.columns = [col.strip() for col in df.columns]
    text_cols = df.select_dtypes(include="object").columns
    for col in text_cols:
        df[col] = df[col].astype(str).str.strip()
    return df


def inspect_quality(df: pd.DataFrame) -> dict:
    """Run missing-value, duplicate, and structural redundancy checks."""
    null_counts = df.isnull().sum()
    exact_dups = int(df.duplicated().sum())
    id_dups = int(df.duplicated(subset=["Customer ID"]).sum()) if "Customer ID" in df.columns else 0

    print("\n--- Data Quality Summary ---")
    print(f"Total missing values      : {int(null_counts.sum())}")
    print(f"Duplicate full rows       : {exact_dups}")
    print(f"Duplicate Customer IDs    : {id_dups}")

    if "Discount Applied" in df.columns and "Promo Code Used" in df.columns:
        identical = int((df["Discount Applied"] == df["Promo Code Used"]).sum())
        print(f"Discount == Promo Code    : {identical:,} / {len(df):,} rows")

    print("\n--- Categorical Cardinality ---")
    for col in CATEGORICAL_COLUMNS:
        if col in df.columns:
            uniq = sorted(df[col].dropna().unique().tolist())
            print(f"  {col:<26} ({len(uniq):>2}): {uniq}")

    return {
        "nulls": int(null_counts.sum()),
        "exact_dups": exact_dups,
        "id_dups": id_dups,
    }


def clean_and_validate(df: pd.DataFrame) -> pd.DataFrame:
    """Deduplicate, coerce numeric types, standardise binary columns, and drop invalid rows."""
    df = strip_whitespace(df)
    df = df.drop_duplicates().reset_index(drop=True)

    for col, dtype in NUMERIC_COLUMNS.items():
        if col in df.columns:
            df[col] = pd.to_numeric(df[col], errors="coerce")

    # Drop rows missing critical numeric fields (if any appear in future data)
    critical = [c for c in ["Customer ID", "Age", "Purchase Amount (USD)", "Previous Purchases"] if c in df.columns]
    df = df.dropna(subset=critical).reset_index(drop=True)

    # Fill any missing review ratings with median (defensive handling)
    if "Review Rating" in df.columns and df["Review Rating"].isnull().any():
        df["Review Rating"] = df["Review Rating"].fillna(df["Review Rating"].median())

    for col, dtype in NUMERIC_COLUMNS.items():
        if col in df.columns and dtype == "int64":
            df[col] = df[col].astype("int64")
        elif col in df.columns:
            df[col] = df[col].astype("float64")

    binary_map = {"yes": "Yes", "no": "No", "true": "Yes", "false": "No", "1": "Yes", "0": "No"}
    for col in ["Subscription Status", "Discount Applied", "Promo Code Used"]:
        if col in df.columns:
            df[col] = df[col].str.lower().map(binary_map).fillna(df[col])

    # Sanity validation checks
    assert (df["Purchase Amount (USD)"] >= 0).all(), "Negative purchase amounts detected."
    assert df["Age"].between(0, 120).all(), "Out-of-range age values detected."
    assert df["Review Rating"].between(1.0, 5.0).all(), "Out-of-range review ratings detected."

    # Check numeric summary
    print("\n--- Numeric Validation Ranges ---")
    for col in NUMERIC_COLUMNS:
        if col in df.columns:
            s = df[col]
            print(f"  {col:<24}: min={s.min():.2f}, max={s.max():.2f}, mean={s.mean():.2f}")

    return df


def export_cleaned_data(df: pd.DataFrame, output_path: Path = OUTPUT_CSV) -> Path:
    """Save the cleaned DataFrame to CSV."""
    output_path.parent.mkdir(parents=True, exist_ok=True)
    df.to_csv(output_path, index=False)
    print(f"\n[OK] Exported cleaned dataset ({len(df):,} rows x {df.shape[1]} cols) to:\n     {output_path}")
    return output_path


def run_cleaning_pipeline() -> pd.DataFrame:
    """Execute the full Phase 1 cleaning workflow."""
    print("=" * 64)
    print("PHASE 1: DATA UNDERSTANDING & CLEANING")
    print("=" * 64)
    raw_df = load_raw_data(RAW_CSV)
    inspect_quality(raw_df)
    cleaned_df = clean_and_validate(raw_df)
    export_cleaned_data(cleaned_df, OUTPUT_CSV)
    return cleaned_df


if __name__ == "__main__":
    run_cleaning_pipeline()
