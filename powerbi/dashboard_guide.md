# Power BI Dashboard Build Guide

> **Note:** `.pbix` is a proprietary binary file format created exclusively by **Power BI Desktop**. Because this workspace runs without Power BI Desktop automation, this folder provides everything needed to recreate the interactive 4-page dashboard in ~15 minutes:
>
> - [`dax_measures.txt`](./dax_measures.txt) — Ready-to-paste KPI measures, advanced CLV calculations, and calculated columns
> - [`powerbi_theme.json`](./powerbi_theme.json) — Importable custom corporate color theme
> - [`dashboard_preview.png`](./dashboard_preview.png) — High-resolution layout preview built from verified dataset metrics

---

## Step 1: Import Data & Theme

1. Open **Power BI Desktop**.
2. Click **Get Data → Text/CSV** and select `data/processed/cleaned_customer_data.csv`.
3. Click **Transform Data** to verify column types:
   - `Customer ID`, `Age`, `Previous Purchases` → **Whole Number**
   - `Purchase Amount (USD)`, `Review Rating` → **Decimal Number**
   - All other columns → **Text**
4. Keep the table name as **`cleaned_customer_data`** and click **Close & Apply**.
5. Go to **View → Themes → Browse for themes** and import `powerbi/powerbi_theme.json`.

---

## Step 2: Add Calculated Columns & DAX Measures

1. In **Data View**, click **New Column** and paste the 4 calculated columns from Section 5 of [`dax_measures.txt`](./dax_measures.txt):
   - `RFM Segment`
   - `Age Group`
   - `Spending Tier`
   - `Annual Purchase Multiplier`
2. Click **New Measure** (or use a dedicated `_Measures` table) and paste Sections 1–3 from [`dax_measures.txt`](./dax_measures.txt).
3. Format measures:
   - `[Total Revenue]`, `[Average Order Value]`, `[Champion Revenue]`, `[Estimated Annual CLV]` → **Currency (`$`)**
   - `[Subscription Rate %]`, `[Discount Usage Rate %]`, `[Category Revenue %]`, `[Payment Preference Match %]` → **Percentage (`0.0%`)**
   - `[Avg Review Rating]`, `[Avg Previous Purchases]` → **Decimal (`0.00`)**

---

## Step 3: Global Slicer Strip (Sync Across Pages)

Place 6 compact dropdown slicers along the top bar of every page (**View → Sync slicers**):
- `Gender` (Male / Female)
- `Category` (Clothing / Accessories / Footwear / Outerwear)
- `Season` (Spring / Summer / Fall / Winter)
- `Location` (50 US states, enable search)
- `Subscription Status` (Yes / No)
- `Payment Method` (6 payment methods)

---

## Step 4: Build the 4 Report Pages

### Page 1 — Executive Summary
- **KPI Card Row (top):** `[Total Purchases]` (3,900), `[Total Revenue]` ($233,081), `[Average Order Value]` ($59.76), `[Avg Review Rating]` (3.75), `[Subscription Rate %]` (27.0%).
- **Middle Row:**
  - *Clustered Column Chart:* **Sales by Category** — X: `Category`, Y: `[Total Revenue]`.
  - *Clustered Column Chart:* **Revenue by Season** — X: `Season`, Y: `[Total Revenue]`.
  - *Clustered Column Chart:* **Revenue by Gender** — X: `Gender`, Y: `[Total Revenue]`.
- **Bottom Row:**
  - *Clustered Bar Chart:* **Top 5 Purchased Items** — Y: `Item Purchased` (Top N = 5 filter by `[Total Purchases]`), X: `[Total Purchases]`.
  - *Column Chart:* **Customers by RFM Tier** — X: `RFM Segment`, Y: `[Total Purchases]`.
  - *Donut Chart:* **Subscription Status** — Legend: `Subscription Status`, Values: `[Total Purchases]`.

### Page 2 — Customer Intelligence
- **KPI Cards:** `[Unique Customers]`, `[Champion Customers]` (1,210), `[Champion Revenue]` ($73,090), `[At-Risk Customers]` (770), `[Avg Previous Purchases]` (25.35).
- **Visuals:**
  - *Bar Chart:* Revenue by `Age Group` (46–55 leads at $45,619).
  - *Column Chart:* `[Estimated Annual CLV]` by `Frequency of Purchases` (Weekly: $3,066).
  - *Stacked Column Chart:* `Gender` × `Subscription Status` (highlights 0 Female subscribers).
  - *Matrix:* Top 20 Champions (`RFM Segment = "Champion"`, sorted by `Previous Purchases` desc).

### Page 3 — Product & Category Performance
- **Visuals:**
  - *Clustered Column Chart:* `[Total Revenue]` & `[Category Revenue %]` by `Category` and `Season`.
  - *Horizontal Bar Chart:* Top 10 `Item Purchased` by `[Total Purchases]`.
  - *Donut Chart:* `Size` distribution (M = 45.0%, L = 27.0%).
  - *Bar Chart:* Top 10 `Color` by `[Total Purchases]`.
  - *Filled Map:* `[Total Revenue]` by `Location` (US States; Montana #1 at $5,784).

### Page 4 — Operations (Payments, Shipping & Discounts)
- **KPI Cards:** `[Discount Usage Rate %]` (43.0%), `[High Spender Orders]` (978), `[Payment Preference Match %]` (15.8%).
- **Visuals:**
  - *Donut Chart:* `Payment Method` share of `[Total Purchases]`.
  - *Column Chart:* `Shipping Type` volume and `[Average Order Value]`.
  - *Clustered Bar Chart:* `[Average Order Value]` by `Discount Applied` (Yes: $59.28 vs No: $60.13).
  - *Table:* High Spenders (>$80) by `Shipping Type` (Express leads with 175 orders).

---

## Step 5: Polish & Publish

- Save as `powerbi/customer_purchase_dashboard.pbix`.
- Verify every page responds smoothly to the 6 global slicers.
- Export screenshots to replace `powerbi/dashboard_preview.png` once built in Power BI Desktop.
