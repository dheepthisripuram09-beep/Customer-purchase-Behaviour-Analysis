"""
main.py
=======
Master pipeline orchestrator for the Customer Purchase Behaviour Analysis
project. Runs data cleaning, SQLite database creation, EDA, customer
segmentation, and visualization generation in sequence.

Usage:
    python python/main.py
"""

import subprocess
import sys
from pathlib import Path

PROJECT_ROOT = Path(__file__).resolve().parent.parent
STEPS = [
    ("Phase 1: Data Cleaning", PROJECT_ROOT / "python" / "data_cleaning.py"),
    ("Phase 3: SQLite Database Build", PROJECT_ROOT / "sql" / "create_database.py"),
    ("Phase 4a: Exploratory Data Analysis", PROJECT_ROOT / "python" / "exploratory_data_analysis.py"),
    ("Phase 4b: Customer Segmentation & CLV", PROJECT_ROOT / "python" / "customer_analysis.py"),
    ("Phase 4c: Visualizations", PROJECT_ROOT / "python" / "data_visualization.py"),
]


def run_step(label: str, script_path: Path) -> None:
    """Execute one pipeline script and raise on failure."""
    print(f"\n{'=' * 64}\n>>> Running {label}\n    Script: {script_path}\n{'=' * 64}")
    if not script_path.exists():
        raise FileNotFoundError(f"Pipeline script not found: {script_path}")
    result = subprocess.run([sys.executable, str(script_path)], check=False)
    if result.returncode != 0:
        raise RuntimeError(f"{label} failed with exit code {result.returncode}")


def main() -> None:
    """Execute the full end-to-end Python analytics pipeline."""
    try:
        for label, script in STEPS:
            run_step(label, script)
        print("\n" + "=" * 64)
        print("PIPELINE COMPLETE — ALL OUTPUTS GENERATED SUCCESSFULLY")
        print(f"  Cleaned CSV     : {PROJECT_ROOT / 'data' / 'processed' / 'cleaned_customer_data.csv'}")
        print(f"  SQLite DB       : {PROJECT_ROOT / 'data' / 'customer_purchase.db'}")
        print(f"  Visualizations  : {PROJECT_ROOT / 'visualizations'}")
        print("=" * 64)
    except Exception as exc:
        print(f"\n[ERROR] Pipeline halted: {exc}", file=sys.stderr)
        sys.exit(1)


if __name__ == "__main__":
    main()
