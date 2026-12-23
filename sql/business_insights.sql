-- =============================================================================
-- FILE: business_insights.sql
-- PROJECT: Customer Purchase Behaviour Analysis
-- DESCRIPTION: Ten targeted SQL queries answering key stakeholder questions.
-- =============================================================================

-- Q1: Which category generates the highest revenue per transaction (AOV)?
SELECT
    Category,
    COUNT(*) AS orders,
    ROUND(SUM(Purchase_Amount_USD), 2) AS total_revenue_usd,
    ROUND(AVG(Purchase_Amount_USD), 2) AS avg_revenue_per_tx_usd
FROM customer_purchases
GROUP BY Category
ORDER BY avg_revenue_per_tx_usd DESC;

-- Q2: What is the peak season by revenue and how does it compare to others?
WITH season_totals AS (
    SELECT
        Season,
        COUNT(*) AS orders,
        ROUND(SUM(Purchase_Amount_USD), 2) AS revenue_usd,
        ROUND(AVG(Purchase_Amount_USD), 2) AS aov_usd
    FROM customer_purchases
    GROUP BY Season
)
SELECT
    Season,
    orders,
    revenue_usd,
    aov_usd,
    ROUND(revenue_usd - (SELECT MAX(revenue_usd) FROM season_totals), 2) AS diff_from_peak_usd,
    ROUND(revenue_usd * 100.0 / (SELECT SUM(revenue_usd) FROM season_totals), 2) AS pct_of_total_rev
FROM season_totals
ORDER BY revenue_usd DESC;

-- Q3: Which payment method is most popular and how does spend compare?
SELECT
    Payment_Method,
    COUNT(*) AS orders,
    ROUND(SUM(Purchase_Amount_USD), 2) AS total_revenue_usd,
    ROUND(AVG(Purchase_Amount_USD), 2) AS avg_spend_usd
FROM customer_purchases
GROUP BY Payment_Method
ORDER BY orders DESC;

-- Q4: Do subscribers spend more per order than non-subscribers?
SELECT
    Subscription_Status,
    COUNT(*) AS customers,
    ROUND(AVG(Purchase_Amount_USD), 2) AS avg_spend_usd,
    ROUND(AVG(Previous_Purchases), 2) AS avg_prev_purchases,
    ROUND(AVG(Review_Rating), 2) AS avg_rating
FROM customer_purchases
GROUP BY Subscription_Status
ORDER BY Subscription_Status DESC;

-- Q5: What is the revenue contribution of Champion customers (Previous_Purchases >= 35)?
WITH total AS (
    SELECT COUNT(*) AS all_cnt, SUM(Purchase_Amount_USD) AS all_rev
    FROM customer_purchases
)
SELECT
    CASE
        WHEN Previous_Purchases >= 35 THEN 'Champion (35+)'
        ELSE 'Other (<35)'
    END AS customer_tier,
    COUNT(*) AS customers,
    ROUND(COUNT(*) * 100.0 / (SELECT all_cnt FROM total), 2) AS pct_customers,
    ROUND(SUM(Purchase_Amount_USD), 2) AS total_revenue_usd,
    ROUND(SUM(Purchase_Amount_USD) * 100.0 / (SELECT all_rev FROM total), 2) AS pct_revenue
FROM customer_purchases
GROUP BY customer_tier
ORDER BY total_revenue_usd DESC;

-- Q6: Which age group has the highest average spend and total revenue?
SELECT
    CASE
        WHEN Age BETWEEN 18 AND 25 THEN '18-25'
        WHEN Age BETWEEN 26 AND 35 THEN '26-35'
        WHEN Age BETWEEN 36 AND 45 THEN '36-45'
        WHEN Age BETWEEN 46 AND 55 THEN '46-55'
        WHEN Age BETWEEN 56 AND 65 THEN '56-65'
        ELSE '66+'
    END AS age_group,
    COUNT(*) AS customers,
    ROUND(SUM(Purchase_Amount_USD), 2) AS total_revenue_usd,
    ROUND(AVG(Purchase_Amount_USD), 2) AS avg_spend_usd
FROM customer_purchases
GROUP BY age_group
ORDER BY avg_spend_usd DESC;

-- Q7: Does using a promo code increase or decrease average spend?
SELECT
    Promo_Code_Used,
    COUNT(*) AS orders,
    ROUND(SUM(Purchase_Amount_USD), 2) AS total_revenue_usd,
    ROUND(AVG(Purchase_Amount_USD), 2) AS avg_spend_usd,
    ROUND(AVG(Review_Rating), 2) AS avg_rating
FROM customer_purchases
GROUP BY Promo_Code_Used
ORDER BY Promo_Code_Used DESC;

-- Q8: What is the most popular shipping type among high spenders (>$80)?
SELECT
    Shipping_Type,
    COUNT(*) AS high_spender_orders,
    ROUND(AVG(Purchase_Amount_USD), 2) AS avg_spend_usd
FROM customer_purchases
WHERE Purchase_Amount_USD > 80
GROUP BY Shipping_Type
ORDER BY high_spender_orders DESC;

-- Q9: Which items have BOTH above-average order volume AND above-average revenue?
WITH item_stats AS (
    SELECT
        Item_Purchased,
        Category,
        COUNT(*) AS orders,
        ROUND(SUM(Purchase_Amount_USD), 2) AS revenue_usd,
        ROUND(AVG(Purchase_Amount_USD), 2) AS avg_price_usd
    FROM customer_purchases
    GROUP BY Item_Purchased, Category
),
averages AS (
    SELECT AVG(orders) AS avg_orders, AVG(revenue_usd) AS avg_revenue
    FROM item_stats
)
SELECT
    i.Item_Purchased,
    i.Category,
    i.orders,
    i.revenue_usd,
    i.avg_price_usd
FROM item_stats i
CROSS JOIN averages a
WHERE i.orders > a.avg_orders
  AND i.revenue_usd > a.avg_revenue
ORDER BY i.revenue_usd DESC;

-- Q10: Which purchase frequency band yields the highest estimated annual CLV?
SELECT
    Frequency_of_Purchases,
    COUNT(*) AS customers,
    ROUND(AVG(Purchase_Amount_USD), 2) AS aov_usd,
    CASE Frequency_of_Purchases
        WHEN 'Weekly'         THEN 52
        WHEN 'Bi-Weekly'      THEN 26
        WHEN 'Fortnightly'    THEN 26
        WHEN 'Monthly'        THEN 12
        WHEN 'Quarterly'      THEN 4
        WHEN 'Every 3 Months' THEN 4
        WHEN 'Annually'       THEN 1
    END AS annual_mult,
    ROUND(AVG(Purchase_Amount_USD) *
        CASE Frequency_of_Purchases
            WHEN 'Weekly'         THEN 52
            WHEN 'Bi-Weekly'      THEN 26
            WHEN 'Fortnightly'    THEN 26
            WHEN 'Monthly'        THEN 12
            WHEN 'Quarterly'      THEN 4
            WHEN 'Every 3 Months' THEN 4
            WHEN 'Annually'       THEN 1
        END, 2) AS est_annual_clv_usd
FROM customer_purchases
GROUP BY Frequency_of_Purchases
ORDER BY est_annual_clv_usd DESC;
