# Customer Purchase Behaviour Analysis — Business Insights Report

## Executive Summary

Analysis of **3,900 customer transactions** (`$233,081` total revenue, `$59.76` AOV, `3.75/5.0` average rating, 19 attributes) reveals a clean, zero-null dataset with strong category concentration (**Clothing + Accessories = 76.6% of revenue**) alongside three striking structural findings that directly shape commercial strategy:

1. **Zero Female subscribers** — all **1,053 subscribers (27.0%)** are Male.
2. **Zero Female discounts & redundant promo field** — all **1,677 discounted orders (43.0%)** went to Male customers, and `Discount Applied` is 100% identical to `Promo Code Used` across all 3,900 rows.
3. **Repeat-purchase cadence drives massive theoretical CLV variance** — Weekly buyers represent **~$3,066/year** vs **~$60/year** for Annual buyers (~51× difference).

> **Analytical Caveat:** Several columns exhibit near-uniform distributions (e.g., purchase amounts `$20–$100`, payment methods `16.2%–17.8%`, shipping types `16.1%–17.3%`, and `Payment Method` matching `Preferred Payment Method` in only **617 / 3,900 rows = 15.8%**), characteristic of benchmark/educational retail datasets. Recommendations below are grounded strictly in the observed figures and note where production telemetry should be checked before scaling spend.

---

## 12 Data-Backed Business Insights

### 1. Clothing & Accessories Generate 76.6% of Total Revenue
- **What the data shows:** **Clothing** leads with **1,737 orders** and **$104,264 (44.73%)**, followed by **Accessories** with **1,240 orders** and **$74,200 (31.83%)**. Together they represent **2,977 orders (76.33%)** and **$178,464 (76.57%)** of revenue. Footwear adds **$36,093 (15.49%)**, and Outerwear adds **$18,524 (7.95%)**.
- **Why it matters:** Revenue growth and retention depend heavily on keeping hero apparel/accessory assortments fresh and maximizing basket attachment.
- **Recommendation:** Launch "Complete the Look" cross-sell bundles pairing top Clothing items (Blouse, Pants, Shirt, Dress) with Accessories (Jewelry, Sunglasses, Belt, Scarf) at checkout.

### 2. Zero Female Customers Hold an Active Subscription
- **What the data shows:** **1,053 customers (27.0%)** are subscribers (`$62,645` revenue, avg **26.08** prior purchases). **All 1,053 subscribers are Male** — **0 of 1,248 Female customers (0.0%)** subscribe, while **1,599 of 2,652 Male customers (60.3%)** do not.
- **Why it matters:** Female customers represent **32.0% of the customer base** (`$75,191` revenue) and have a slightly higher AOV (**$60.25** vs Male **$59.54**), making them a completely untapped recurring-revenue cohort.
- **Recommendation:** Audit the subscription enrollment flow for segment-level gaps and launch a Female-focused loyalty/subscription pilot offering perks such as free Express shipping and early seasonal drops.

### 3. Discounts Show Lower AOV and Exclusive Male Concentration
- **What the data shows:** **1,677 orders (43.0%)** used a discount (`$99,411` revenue, AOV **$59.28**), compared with **2,223 full-price orders (57.0%)** (`$133,670`, AOV **$60.13**). Every subscriber (**1,053**) received a discount, **624 non-subscribing Males** received a discount, and **0 Female customers** received a discount.
- **Why it matters:** Blanket discounts correlate with a **$0.85 lower AOV** rather than larger baskets, risking margin erosion without incremental spend.
- **Recommendation:** Replace unconditional promo codes with **tiered minimum-spend offers** (e.g., 10% off orders ≥ `$75`) available to both Male and Female shoppers, and measure incremental margin lift via A/B testing.

### 4. `Discount Applied` and `Promo Code Used` Are 100% Identical
- **What the data shows:** Across all **3,900 rows**, `Discount Applied == Promo Code Used` with zero exceptions (**1,677 Yes / 2,223 No**).
- **Why it matters:** In predictive modeling, keeping both creates perfect multicollinearity; in analytics, it prevents separating automatic markdowns/loyalty discounts from customer-entered promo campaigns.
- **Recommendation:** Drop one column in downstream ML models and update checkout event logging to record automated discounts, loyalty perks, and manual promo codes separately.

### 5. Fall Leads Revenue While Spring Leads Order Volume
- **What the data shows:** **Fall** generates the highest revenue (**$60,018**, 25.75%, AOV **$61.56**) across 975 orders; **Spring** leads order volume (**999 orders**, `$58,679`, AOV **$58.74**); **Winter** follows closely (**$58,607**, 971 orders, AOV **$60.36**); **Summer** trails (**$55,777**, 955 orders, AOV **$58.41**).
- **Why it matters:** Quarterly spread between peak and trough revenue is only **7.6%** (`$4,241`), showing steady year-round demand with a modest higher-ticket lift in Fall and Winter.
- **Recommendation:** Maintain balanced year-round core inventory, avoid heavy end-of-season overbuying, and test slightly higher-margin outerwear/apparel bundles in Fall (when AOV peaks at `$61.56`).

### 6. Champion & Loyal Customers Contribute 62.1% of Revenue
- **What the data shows:** Using `Previous Purchases` as a loyalty proxy:
  - **Champion (35+):** 1,210 customers (31.03%), **$73,090 (31.36%)**, AOV **$60.40**, avg **42.63** prior orders.
  - **Loyal (20–34):** 1,212 customers (31.08%), **$71,680 (30.75%)**, AOV **$59.14**, avg **27.02** prior orders.
  - **At-Risk (10–19):** 770 customers (19.74%), **$45,169 (19.38%)**, AOV **$58.66**, avg **14.47** prior orders.
  - **New (1–9):** 708 customers (18.15%), **$43,142 (18.51%)**, AOV **$60.94**, avg **4.80** prior orders.
- **Why it matters:** **2,422 repeat customers (62.1%)** drive **$144,770** in current revenue, while **770 At-Risk customers** represent `$45,169` at risk of stalling before reaching Loyal status.
- **Recommendation:** Launch a VIP tier for Champions (early access, free Express upgrades) and a 30-day win-back email sequence for At-Risk buyers highlighting top-rated items.

### 7. Purchase Cadence Creates a ~51× Gap in Estimated Annual CLV
- **What the data shows:** Multiplying each cadence band's AOV by annual order frequency yields:
  - **Weekly (52×):** 539 customers, AOV `$58.97` → **~$3,066.44/yr**
  - **Bi-Weekly (26×):** 547 customers, AOV `$60.69` → **~$1,577.94/yr**
  - **Fortnightly (26×):** 542 customers, AOV `$59.05` → **~$1,535.30/yr**
  - **Monthly (12×):** 553 customers, AOV `$59.33` → **~$711.96/yr**
  - **Every 3 Months / Quarterly (4×):** 584 / 563 customers → **~$240/yr**
  - **Annually (1×):** 572 customers, AOV `$60.17` → **~$60.17/yr**
- **Why it matters:** Because AOV is nearly identical across bands (`$58.97–$60.69`), **purchase frequency**—not basket size—is the dominant lever on lifetime revenue.
- **Recommendation:** Target Monthly and Quarterly buyers with automated restock reminders, seasonal lookbooks, and "Subscribe & Save" nudges to shift even 10% up one cadence tier.

### 8. Sizes M and L Drive 72.0% of Total Unit Demand
- **What the data shows:** **M** leads with **1,755 orders (45.0%, `$105,167`)**, followed by **L** (**1,053 orders, 27.0%, `$61,667`**), **S** (**663 orders, 17.0%, `$40,468`**), and **XL** (**429 orders, 11.0%, `$25,779`**).
- **Why it matters:** Running out of Size M or L leaves nearly three-quarters of demand exposed to lost sales.
- **Recommendation:** Weight safety-stock replenishment to match the observed **45% M / 27% L / 17% S / 11% XL** demand curve and audit XS demand if omitted intentionally.

### 9. Age 46–55 Leads Total Revenue; Age 18–25 Leads AOV & Satisfaction
- **What the data shows:** **46–55** generates the highest revenue (**$45,619**, 753 orders), closely followed by **56–65** (**$44,352**, 750 orders) and **26–35** (**$44,342**, 742 orders). Meanwhile, **18–25** posts the highest AOV (**$60.65**) and highest average rating (**3.82/5.0**).
- **Why it matters:** Broad age parity means no single generation dominates revenue, so one-size-fits-all creative underperforms.
- **Recommendation:** Segment campaigns by cohort — emphasize fit, durability, and convenience for **46–65**, and lean into trend bundles and social referrals for **18–25**.

### 10. Top 5 Items Are led by Blouse, Pants, Jewelry, Shirt & Dress
- **What the data shows:** Across **25 unique products**, **Blouse**, **Pants**, and **Jewelry** tie at **171 orders each**. By revenue, **Blouse ($10,410)**, **Shirt ($10,332)**, **Dress ($10,320)**, **Pants ($10,090)**, and **Jewelry ($10,010)** lead — together contributing **848 orders (21.7%)** and **$51,162 (22.0%)**.
- **Why it matters:** Core wardrobe staples (tops, bottoms, dresses, jewelry) generate stable velocity, while **Jeans** trails at **124 orders**.
- **Recommendation:** Prioritize inventory availability and homepage placement for the top 5 products, and investigate Jeans sizing/pricing/fit to close the ~27% order gap versus Pants.

### 11. High Spenders (>$80) Prefer Express and Free Shipping
- **What the data shows:** Across **978 orders strictly above $80**, **Express** is #1 (**175 orders**), followed by **Free Shipping (171)** and **2-Day Shipping (164)** — whereas overall Free Shipping leads (**675 orders**), followed by Standard (**654**).
- **Why it matters:** Higher-value customers value speed as much as cost savings; offering Express as a reward aligns directly with their behavior.
- **Recommendation:** Promote a **free Express shipping upgrade on orders ≥ $80** to incentivize mid-basket buyers (`$55–$79`) to add one more item.

### 12. Payment Methods Are Evenly Split — Preference Alignment Is Only 15.8%
- **What the data shows:** Actual payment usage spans **Credit Card (696, 17.85%, `$42,567`)**, **Venmo (653, 16.74%)**, **Cash (648, 16.62%)**, **PayPal (638, 16.36%)**, **Debit Card (633, 16.23%)**, and **Bank Transfer (632, 16.21%)**. However, `Payment Method` matches `Preferred Payment Method` in only **617 of 3,900 rows (15.8%)** — roughly what random chance across 6 options (`1/6 = 16.7%`) produces.
- **Why it matters:** Dropping any rail risks alienating ~16% of shoppers, and the 15.8% match rate is a key diagnostic showing why production checkout telemetry should be verified before running "default-payment" experiments.
- **Recommendation:** Continue supporting all 6 payment methods at checkout, and instrument saved-payment defaults cleanly in live production logs.

---

## Prioritized Recommendations Summary

| # | Initiative | Target Segment / Area | Expected Impact | Priority |
|---|---|---|---|---|
| 1 | "Complete the Look" cross-sell bundles | Clothing + Accessories (76.6% rev) | Higher AOV & basket attach | **High** |
| 2 | Female subscription/loyalty pilot | 1,248 Female shoppers (0% sub rate) | New recurring revenue stream | **High** |
| 3 | Minimum-spend discount thresholds (`$75+`) | Promo / discount orders (43% rate) | Protect margin & raise AOV | **High** |
| 4 | Champion VIP tier & At-Risk win-back | 1,210 Champions / 770 At-Risk | Retain `$73k` & recover `$45k` | **High** |
| 5 | Cadence-acceleration email flows | Monthly / Quarterly buyers | Shift upward toward `$1.5k–$3k` CLV | **High** |
| 6 | M & L safety-stock allocation | Sizes M (45%) & L (27%) | Reduce lost sales from stockouts | **Medium** |
| 7 | Free Express shipping upgrade at `$80+` | Mid-to-high baskets | Lift `$55–$79` baskets over `$80` | **Medium** |
| 8 | Separate discount vs promo code logging | Checkout analytics schema | Accurate promo ROI attribution | **Medium** |
| 9 | Age-cohort creative positioning | 46–65 (volume) & 18–25 (AOV/rating) | Improved conversion efficiency | **Medium** |
| 10 | Retain all 6 payment methods | Checkout UX | Prevent ~16% rail-drop friction | **Low** |
