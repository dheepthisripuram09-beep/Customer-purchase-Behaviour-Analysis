"""
create_database.py
==================
Creates and populates the SQLite database at data/customer_purchase.db
from data/processed/cleaned_customer_data.csv (falling back to
data/raw/customer_shopping_data.csv if the processed file does not exist).

Usage:
    python sql/create_database.py
"""

import csv
import sqlite3
from pathlib import Path

SQL_DIR = Path(__file__).resolve().parent
PROJECT_ROOT = SQL_DIR.parent
SCHEMA_SQL = SQL_DIR / "create_database.sql"
PROCESSED_CSV = PROJECT_ROOT / "data" / "processed" / "cleaned_customer_data.csv"
RAW_CSV = PROJECT_ROOT / "data" / "raw" / "customer_shopping_data.csv"
DB_PATH = PROJECT_ROOT / "data" / "customer_purchase.db"

COLUMNS = [
    ("Customer ID", int),
    ("Age", int),
    ("Gender", str),
    ("Item Purchased", str),
    ("Category", str),
    ("Purchase Amount (USD)", float),
    ("Location", str),
    ("Size", str),
    ("Color", str),
    ("Season", str),
    ("Review Rating", float),
    ("Subscription Status", str),
    ("Payment Method", str),
    ("Shipping Type", str),
    ("Discount Applied", str),
    ("Promo Code Used", str),
    ("Previous Purchases", int),
    ("Preferred Payment Method", str),
    ("Frequency of Purchases", str),
]


def load_rows(csv_path: Path) -> list[tuple]:
    """Read CSV rows and coerce values to match the SQLite table schema."""
    records = []
    with csv_path.open("r", encoding="utf-8-sig", newline="") as handle:
        reader = csv.DictReader(handle)
        for row in reader:
            cleaned = {k.strip(): v.strip() for k, v in row.items()}
            records.append(tuple(cast(cleaned[col]) for col, cast in COLUMNS))
    return records


def build_database() -> None:
    """Create the SQLite database, execute DDL, insert rows, and verify count."""
    csv_path = PROCESSED_CSV if PROCESSED_CSV.exists() else RAW_CSV
    if not csv_path.exists():
        raise FileNotFoundError(f"Neither {PROCESSED_CSV} nor {RAW_CSV} was found.")
    if not SCHEMA_SQL.exists():
        raise FileNotFoundError(f"Schema file not found: {SCHEMA_SQL}")

    DB_PATH.parent.mkdir(parents=True, exist_ok=True)
    ddl = SCHEMA_SQL.read_text(encoding="utf-8")
    rows = load_rows(csv_path)

    with sqlite3.connect(DB_PATH) as conn:
        conn.executescript(ddl)
        placeholders = ", ".join(["?"] * len(COLUMNS))
        conn.executemany(
            f"INSERT INTO customer_purchases VALUES ({placeholders})",
            rows,
        )
        conn.commit()
        count = conn.execute("SELECT COUNT(*) FROM customer_purchases").fetchone()[0]
        revenue = conn.execute(
            "SELECT ROUND(SUM(Purchase_Amount_USD), 2) FROM customer_purchases"
        ).fetchone()[0]

    print(f"[OK] Database created : {DB_PATH}")
    print(f"[OK] Source CSV       : {csv_path}")
    print(f"[OK] Rows inserted    : {count:,}")
    print(f"[OK] Total revenue    : ${revenue:,.2f}")


if __name__ == "__main__":
    build_database()
