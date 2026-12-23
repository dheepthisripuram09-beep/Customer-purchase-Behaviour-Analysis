-- =============================================================================
-- FILE: customer_analysis.sql
-- PROJECT: Customer Purchase Behaviour Analysis
-- DESCRIPTION: Demographics, RFM-style segmentation, subscription behaviour,
--              geography, purchase frequency, and estimated annual CLV.
-- =============================================================================

-- 1. Gender-wise order count, revenue, AOV, and rating
SELECT
    Gender,
    COUNT(*)                                AS customer_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM customer_purchases), 2) AS pct_of_customers,
    ROUND(SUM(Purchase_Amount_USD), 2)      AS total_revenue_usd,
    ROUND(SUM(Purchase_Amount_USD) * 100.0 / (SELECT SUM(Purchase_Amount_USD) FROM customer_purchases), 2) AS pct_of_revenue,
    ROUND(AVG(Purchase_Amount_USD), 2)      AS avg_spend_usd,
    ROUND(AVG(Previous_Purchases), 2)       AS avg_prev_purchases,
    ROUND(AVG(Review_Rating), 2)            AS avg_rating
FROM customer_purchases
GROUP BY Gender
ORDER BY total_revenue_usd DESC;

-- 2. Age group segmentation
SELECT
    CASE
        WHEN Age BETWEEN 18 AND 25 THEN '18-25'
        WHEN Age BETWEEN 26 AND 35 THEN '26-35'
        WHEN Age BETWEEN 36 AND 45 THEN '36-45'
        WHEN Age BETWEEN 46 AND 55 THEN '46-55'
        WHEN Age BETWEEN 56 AND 65 THEN '56-65'
        ELSE '66+'
    END AS age_group,
    COUNT(*)                                AS customer_count,
    ROUND(SUM(Purchase_Amount_USD), 2)      AS total_revenue_usd,
    ROUND(AVG(Purchase_Amount_USD), 2)      AS avg_spend_usd,
    ROUND(AVG(Previous_Purchases), 2)       AS avg_prev_purchases,
    ROUND(AVG(Review_Rating), 2)            AS avg_rating
FROM customer_purchases
GROUP BY age_group
ORDER BY age_group;

-- 3. RFM-style segmentation using Previous_Purchases as loyalty/frequency proxy
WITH segmented AS (
    SELECT
        *,
        CASE
            WHEN Previous_Purchases >= 35 THEN 'Champion'
            WHEN Previous_Purchases >= 20 THEN 'Loyal'
            WHEN Previous_Purchases >= 10 THEN 'At-Risk'
            ELSE 'New'
        END AS rfm_segment
    FROM customer_purchases
)
SELECT
    rfm_segment,
    COUNT(*)                                AS customer_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM customer_purchases), 2) AS pct_of_customers,
    ROUND(SUM(Purchase_Amount_USD), 2)      AS total_revenue_usd,
    ROUND(SUM(Purchase_Amount_USD) * 100.0 / (SELECT SUM(Purchase_Amount_USD) FROM customer_purchases), 2) AS pct_of_revenue,
    ROUND(AVG(Purchase_Amount_USD), 2)      AS avg_spend_usd,
    ROUND(AVG(Previous_Purchases), 2)       AS avg_prev_purchases,
    ROUND(AVG(Review_Rating), 2)            AS avg_rating
FROM segmented
GROUP BY rfm_segment
ORDER BY total_revenue_usd DESC;

-- 4. Subscription vs Non-subscription comparison
SELECT
    Subscription_Status,
    COUNT(*)                                AS customer_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM customer_purchases), 2) AS pct_of_customers,
    ROUND(SUM(Purchase_Amount_USD), 2)      AS total_revenue_usd,
    ROUND(AVG(Purchase_Amount_USD), 2)      AS avg_spend_usd,
    ROUND(AVG(Previous_Purchases), 2)       AS avg_prev_purchases,
    ROUND(AVG(Review_Rating), 2)            AS avg_rating
FROM customer_purchases
GROUP BY Subscription_Status
ORDER BY Subscription_Status DESC;

-- 5. Top 10 US states by revenue
SELECT
    Location,
    COUNT(*)                                AS order_count,
    ROUND(SUM(Purchase_Amount_USD), 2)      AS total_revenue_usd,
    ROUND(AVG(Purchase_Amount_USD), 2)      AS avg_spend_usd,
    ROUND(AVG(Review_Rating), 2)            AS avg_rating
FROM customer_purchases
GROUP BY Location
ORDER BY total_revenue_usd DESC
LIMIT 10;

-- 6. Purchase frequency breakdown
SELECT
    Frequency_of_Purchases,
    COUNT(*)                                AS customer_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM customer_purchases), 2) AS pct_of_customers,
    ROUND(SUM(Purchase_Amount_USD), 2)      AS total_revenue_usd,
    ROUND(AVG(Purchase_Amount_USD), 2)      AS avg_spend_usd
FROM customer_purchases
GROUP BY Frequency_of_Purchases
ORDER BY customer_count DESC;

-- 7. Estimated Annual CLV per frequency band
-- Assumption: CLV = Avg Order Value × Annual Purchase Multiplier
SELECT
    Frequency_of_Purchases,
    COUNT(*) AS customer_count,
    ROUND(AVG(Purchase_Amount_USD), 2) AS avg_order_value_usd,
    CASE Frequency_of_Purchases
        WHEN 'Weekly'         THEN 52
        WHEN 'Bi-Weekly'      THEN 26
        WHEN 'Fortnightly'    THEN 26
        WHEN 'Monthly'        THEN 12
        WHEN 'Quarterly'      THEN 4
        WHEN 'Every 3 Months' THEN 4
        WHEN 'Annually'       THEN 1
        ELSE 0
    END AS annual_purchases_est,
    ROUND(AVG(Purchase_Amount_USD) *
        CASE Frequency_of_Purchases
            WHEN 'Weekly'         THEN 52
            WHEN 'Bi-Weekly'      THEN 26
            WHEN 'Fortnightly'    THEN 26
            WHEN 'Monthly'        THEN 12
            WHEN 'Quarterly'      THEN 4
            WHEN 'Every 3 Months' THEN 4
            WHEN 'Annually'       THEN 1
            ELSE 0
        END, 2) AS est_annual_clv_usd
FROM customer_purchases
GROUP BY Frequency_of_Purchases
ORDER BY est_annual_clv_usd DESC;

-- 8. Top 20 highest-value Champion customers (Previous_Purchases >= 35)
SELECT
    Customer_ID,
    Age,
    Gender,
    Location,
    Item_Purchased,
    Category,
    Purchase_Amount_USD,
    Previous_Purchases,
    Frequency_of_Purchases,
    Subscription_Status
FROM customer_purchases
WHERE Previous_Purchases >= 35
ORDER BY Previous_Purchases DESC, Purchase_Amount_USD DESC
LIMIT 20;

-- 9. Average Review Rating by Category
SELECT
    Category,
    COUNT(*) AS order_count,
    ROUND(AVG(Review_Rating), 2) AS avg_rating,
    MIN(Review_Rating) AS min_rating,
    MAX(Review_Rating) AS max_rating
FROM customer_purchases
GROUP BY Category
ORDER BY avg_rating DESC;

-- 10. Cross-analysis: Gender x Category revenue and orders
SELECT
    Gender,
    Category,
    COUNT(*) AS order_count,
    ROUND(SUM(Purchase_Amount_USD), 2) AS total_revenue_usd,
    ROUND(AVG(Purchase_Amount_USD), 2) AS avg_spend_usd
FROM customer_purchases
GROUP BY Gender, Category
ORDER BY Gender, total_revenue_usd DESC;
