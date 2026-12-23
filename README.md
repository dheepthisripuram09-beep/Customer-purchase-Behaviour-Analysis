# 🛒 Customer Purchase Behaviour Analysis — End-to-End Data Analytics

![Python](https://img.shields.io/badge/Python-3.11%2B-3776AB?logo=python&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-SQLite3-003B57?logo=sqlite&logoColor=white)
![Excel](https://img.shields.io/badge/Excel-openpyxl-217346?logo=microsoftexcel&logoColor=white)
![Power BI](https://img.shields.io/badge/Power%20BI-DAX%20%26%20Guide-F2C811?logo=powerbi&logoColor=black)
![License](https://img.shields.io/badge/License-MIT-blue)

A complete, portfolio-ready **End-to-End Data Analytics** project analyzing **3,900 customer transactions** (`$233,081` total revenue) across **Excel, SQL (SQLite), Python, Jupyter Notebook, and Power BI**. Every single metric, chart, query, and recommendation in this repository is computed directly from the untouched source dataset.

---

## 📑 Table of Contents

- [Project Overview](#-project-overview)
- [Problem Statement](#-problem-statement)
- [Project Objectives](#-project-objectives)
- [Dataset Description](#-dataset-description)
- [Technologies Used](#-technologies-used)
- [Project Workflow](#-project-workflow)
- [Repository Structure](#-repository-structure)
- [Phase-by-Phase Deliverables](#-phase-by-phase-deliverables)
- [Key Visuals & Power BI Preview](#-key-visuals--power-bi-preview)
- [Key Business Insights](#-key-business-insights)
- [Business Recommendations](#-business-recommendations)
- [Installation & How to Run](#-installation--how-to-run)
- [Analytical Caveats & Future Improvements](#-analytical-caveats--future-improvements)
- [License](#-license)

---

## 📌 Project Overview

Modern retail teams need clear answers on **what customers buy**, **when demand peaks**, **which segments drive revenue**, and **how discounts, subscriptions, payments, and shipping shape basket value**. This project executes the full analytics lifecycle—from raw CSV inspection to SQL querying, Python segmentation & CLV modeling, formatted Excel reporting, and a Power BI dashboard package.

| KPI | Verified Value |
|---|---|
| **Total Transactions** | `3,900` |
| **Total Revenue** | `$233,081.00` |
| **Average Order Value (AOV)** | `$59.76` |
| **Unique Customers** | `3,900` |
| **Average Review Rating** | `3.75 / 5.00` (observed range: `2.5–5.0`) |
| **Active Subscribers** | `1,053` (`27.0%` — all Male) |
| **Discount / Promo Orders** | `1,677` (`43.0%` — all Male) |

---

## ❓ Problem Statement

A retail business wants to optimize merchandising, loyalty programs, promotional discounting, and fulfillment strategies. Without structured analysis across product, demographic, and behavioral attributes, teams risk misallocating inventory, eroding margins with untargeted discounts, and overlooking high-value customer cohorts.

---

## 🎯 Project Objectives

1. **Validate & clean** the raw CSV dataset without modifying the source file.
2. **Build a formatted Excel workbook** containing raw/cleaned data, quality audit, pivot-style summaries, live formulas, and native charts.
3. **Design a normalized SQLite database** and author modular SQL scripts covering cleaning checks, sales, customers, and stakeholder questions.
4. **Perform Python EDA, RFM-style segmentation, and CLV estimation** via modular scripts and a Google Colab-compatible Jupyter Notebook.
5. **Prepare a complete Power BI dashboard package** with DAX measures, custom JSON theme, step-by-step build guide, and visual layout preview.
6. **Deliver actionable, data-backed business insights** and an executive PDF summary.

---

## 📊 Dataset Description

- **Source file:** `data/raw/customer_shopping_data.csv` (preserved untouched)
- **Dimensions:** `3,900` rows × `19` columns (`0` nulls, `0` duplicates, `0` whitespace issues)

| Column | Type | Description |
|---|---|---|
| `Customer ID` | Integer | Unique transaction/customer ID (`1–3900`) |
| `Age` | Integer | Customer age in years (`18–70`, mean `44.07`) |
| `Gender` | Text | `Male` (68.0%) or `Female` (32.0%) |
| `Item Purchased` | Text | Product name (`25` unique items) |
| `Category` | Text | `Clothing`, `Accessories`, `Footwear`, `Outerwear` |
| `Purchase Amount (USD)` | Numeric | Order value in USD (`$20–$100`) |
| `Location` | Text | US State (`50` states) |
| `Size` | Text | `S`, `M`, `L`, `XL` |
| `Color` | Text | Product color (`25` unique colors) |
| `Season` | Text | `Spring`, `Summer`, `Fall`, `Winter` |
| `Review Rating` | Float | Customer rating (`2.5–5.0`, mean `3.75`) |
| `Subscription Status` | Text | `Yes` (`1,053`) / `No` (`2,847`) |
| `Payment Method` | Text | Payment rail used at checkout (`6` methods) |
| `Shipping Type` | Text | Fulfillment option selected (`6` types) |
| `Discount Applied` | Text | `Yes` (`1,677`) / `No` (`2,223`) |
| `Promo Code Used` | Text | Identical to `Discount Applied` in all 3,900 rows |
| `Previous Purchases` | Integer | Historical purchase count (`1–50`, mean `25.35`) |
| `Preferred Payment Method` | Text | Stated preferred payment method (`6` methods) |
| `Frequency of Purchases` | Text | Purchase cadence (`7` bands: Weekly → Annually) |

---

## 🛠️ Technologies Used

- **Excel (`openpyxl 3.1.5`)** — Multi-sheet workbook, live formulas, quality audit, native charts
- **SQL (`SQLite 3.50.4`)** — Schema DDL, indexes, 42 verified analytical queries
- **Python (`3.14` / `3.11+`)** — `pandas`, `numpy`, `matplotlib`, `seaborn`, `sqlite3`, `openpyxl`
- **Jupyter / Google Colab** — Reproducible 17-cell interactive notebook
- **Power BI Desktop** — DAX measures, JSON theme, 4-page build guide & layout mockup
- **Git / GitHub** — Portfolio-ready repository layout & `.gitignore`

---

## 🔄 Project Workflow

1. **Phase 1 — Data Understanding & Cleaning:** Raw audit (nulls, duplicates, whitespace, type validation, structural redundancy checks) → export `data/processed/cleaned_customer_data.csv`.
2. **Phase 2 — Excel Analysis:** Build `excel/customer_purchase_analysis.xlsx` (11 sheets, live formulas, 6 native charts).
3. **Phase 3 — SQL Analysis:** Create `data/customer_purchase.db`, load 3,900 rows, run and verify all 42 SQL queries across 5 `.sql` files.
4. **Phase 4 — Python Analytics & Visualizations:** Execute modular `.py` scripts and Colab notebook; save 10 PNG charts to `visualizations/`.
5. **Phase 5 — Power BI Preparation:** Deliver DAX measures, JSON theme, step-by-step guide, and layout preview PNG.
6. **Phase 6 — Insights & Reporting:** Compile 12 verified insights (`reports/business_insights.md`) and a 3-page PDF report (`reports/project_summary.pdf`).

---

## 🗂️ Repository Structure

```text
Customer-Purchase-Behaviour-Analysis/
├── data/
│   ├── raw/
│   │   └── customer_shopping_data.csv      # Untouched source CSV (3,900 x 19)
│   ├── processed/
│   │   └── cleaned_customer_data.csv       # Cleaned, validated CSV (3,900 x 19)
│   └── customer_purchase.db                # Generated SQLite DB (gitignored)
├── excel/
│   ├── create_excel_report.py              # Reproducible openpyxl generator
│   └── customer_purchase_analysis.xlsx     # 11-sheet workbook w/ live formulas & charts
├── sql/
│   ├── create_database.sql                 # DDL schema + 8 indexes
│   ├── create_database.py                  # Loads CSV into SQLite DB
│   ├── data_cleaning.sql                   # 9 data quality & anomaly queries
│   ├── sales_analysis.sql                  # 13 sales, product & channel queries
│   ├── customer_analysis.sql               # 10 demographic, RFM & CLV queries
│   └── business_insights.sql               # 10 stakeholder Q&A queries
├── python/
│   ├── data_cleaning.py                    # Phase 1 Pandas cleaning pipeline
│   ├── exploratory_data_analysis.py        # Descriptive stats & breakdowns
│   ├── customer_analysis.py                # RFM segments, Age Groups & CLV
│   ├── data_visualization.py               # Matplotlib/Seaborn 10-chart script
│   └── main.py                             # End-to-end pipeline orchestrator
├── notebooks/
│   └── customer_purchase_analysis.ipynb    # Google Colab & Jupyter notebook
├── powerbi/
│   ├── dax_measures.txt                    # Core KPI, RFM, CLV & calc columns
│   ├── dashboard_guide.md                  # 4-page Power BI Desktop build guide
│   ├── powerbi_theme.json                  # Importable corporate color theme
│   ├── dashboard_preview.png               # Page 1: Executive Summary preview
│   ├── page2_customers_preview.png         # Page 2: Customer Intelligence preview
│   ├── page3_products_preview.png          # Page 3: Products & Geography preview
│   ├── page4_operations_preview.png        # Page 4: Operations & Audit preview
│   └── dashboard_showcase.pdf              # Combined 4-page BI design deck
├── visualizations/
│   ├── category_analysis.png
│   ├── gender_analysis.png
│   ├── seasonal_analysis.png
│   ├── payment_analysis.png
│   ├── customer_spending.png
│   ├── rfm_segments.png
│   ├── age_analysis.png
│   ├── top_items.png
│   ├── shipping_analysis.png
│   └── subscription_analysis.png
├── reports/
│   ├── business_insights.md                # 12 verified insights + action table
│   └── project_summary.pdf                 # 3-page executive PDF report
├── requirements.txt
├── .gitignore
├── LICENSE
└── README.md
```

---

## 📦 Phase-by-Phase Deliverables

- **Excel (`excel/customer_purchase_analysis.xlsx`):** 11 sheets — `Dashboard_Summary` (live Excel formulas), `Raw_Data`, `Cleaned_Data`, `Data_Cleaning_Report`, `Category_Analysis`, `Seasonal_Analysis`, `Gender_Analysis`, `Customer_Segments`, `Payment_and_Shipping`, `Top_Products`, `Business_Insights` + 6 native Excel charts.
- **SQL (`sql/*.sql`):** **42 executable SQLite queries** verified directly against `data/customer_purchase.db` (`3,900` rows, `$233,081.00` total revenue).
- **Python (`python/*.py` & `notebooks/*.ipynb`):** Clean, modular scripts using relative paths (`pathlib`) and zero hardcoded machine paths. Note: `visualizations/*.png` in this build were rendered directly from `cleaned_customer_data.csv` using Pillow, and `python/data_visualization.py` reproduces the same 10 charts with Matplotlib/Seaborn once `requirements.txt` is installed.
- **Power BI (`powerbi/`):** Because `.pbix` is a proprietary binary format requiring Power BI Desktop, this folder supplies the complete DAX measures, theme JSON, step-by-step build instructions, and visual mockup (`dashboard_preview.png`) so the live `.pbix` can be assembled in ~15 minutes.

---

## 🖼️ Key Visuals & Power BI Layout Previews

*(Design mockups built directly from verified CSV metrics. Follow [`powerbi/dashboard_guide.md`](powerbi/dashboard_guide.md) to assemble the live interactive `.pbix` in Power BI Desktop, or view the combined 4-page deck in [`powerbi/dashboard_showcase.pdf`](powerbi/dashboard_showcase.pdf).)*

### Page 1 — Executive Summary
![Power BI Page 1 — Executive Summary](powerbi/dashboard_preview.png)

### Page 2 — Customer Intelligence
![Power BI Page 2 — Customer Intelligence](powerbi/page2_customers_preview.png)

### Page 3 — Products, Sizes & Geography
![Power BI Page 3 — Products & Geography](powerbi/page3_products_preview.png)

### Page 4 — Operations (Payments, Shipping & Discounts)
![Power BI Page 4 — Operations](powerbi/page4_operations_preview.png)

### Seasonal Revenue by Category
![Seasonal Revenue by Category](visualizations/seasonal_analysis.png)

---

## 💡 Key Business Insights

1. **Clothing & Accessories drive 76.6% of revenue:** Clothing (`$104,264`, 44.7%) + Accessories (`$74,200`, 31.8%) account for `$178,464` of total sales.
2. **Untapped Female Subscription Opportunity:** **0 of 1,248 Female customers** hold an active subscription — all **1,053 subscribers (27.0%)** are Male.
3. **Discounting Paradox:** All **1,677 discounted orders (43.0%)** went to Male customers, and discounted AOV (**`$59.28`**) is slightly lower than full-price (**`$60.13`**).
4. **Champion & Loyal Retention Base:** Champions (`1,210`, `$73,090`) + Loyal (`1,212`, `$71,680`) generate **62.1% of revenue (`$144,770`)**.
5. **Purchase Cadence Drives CLV:** Weekly buyers represent **~$3,066/year** est. CLV versus **~$60/year** for Annual buyers (~51× difference).

See [`reports/business_insights.md`](reports/business_insights.md) for all **12 insights** and the prioritized recommendations matrix.

---

## 🚀 Business Recommendations

1. **Bundle Clothing + Accessories** ("Complete the Look") to lift basket attach rates.
2. **Launch a Female loyalty/subscription pilot** to capture recurring revenue from 32% of customers.
3. **Introduce minimum-spend promo thresholds (`$75+`)** instead of unconditional discounting.
4. **Create a VIP tier for Champions** and a win-back email sequence for the **770 At-Risk customers**.
5. **Weight inventory safety stock toward Sizes M (45%) & L (27%)** and offer free **Express shipping upgrades at `$80+`**.

---

## ⚙️ Installation & How to Run

```bash
# 1. Clone the repository
git clone https://github.com/<your-username>/Customer-Purchase-Behaviour-Analysis.git
cd Customer-Purchase-Behaviour-Analysis

# 2. Install Python dependencies
pip install -r requirements.txt

# 3. Run the full end-to-end pipeline (cleaning → SQLite DB → EDA → CLV → charts)
python python/main.py

# 4. Rebuild the formatted Excel workbook (optional)
python excel/create_excel_report.py
```

Or open `notebooks/customer_purchase_analysis.ipynb` directly in **Google Colab** or **Jupyter Notebook**.

---

## ⚠️ Analytical Caveats & Future Improvements

- **Synthetic-style parity:** Payment methods, shipping types, purchase amounts (`$20–$100`), and seasons are nearly uniform, and `Payment Method` matches `Preferred Payment Method` only **15.8%** of the time. Always validate behavioral findings against live production telemetry before committing marketing spend.
- **No exact transaction dates:** Adding timestamped order data enables true Recency in RFM, cohort retention heatmaps, YoY/MoM growth, and forecasting.
- **Future enhancements:**
  - Build and attach the native `powerbi/customer_purchase_dashboard.pbix` in Power BI Desktop.
  - Add K-Means clustering and churn prediction models (Scikit-learn).
  - Deploy an automated GitHub Actions check validating SQL queries and Python scripts.
  - Split automatic discounts vs. customer-entered promo codes in source telemetry.
  - Add market-basket / association-rule analysis once multi-item order IDs are available.

---

## 📄 License

This project is licensed under the **MIT License** — see [`LICENSE`](LICENSE) for details.
