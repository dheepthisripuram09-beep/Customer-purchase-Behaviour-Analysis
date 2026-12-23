-- =============================================================================
-- FILE: sales_analysis.sql
-- PROJECT: Customer Purchase Behaviour Analysis
-- DESCRIPTION: Core sales, product, seasonal, payment, discount, promo code,
--              and shipping performance queries.
-- =============================================================================

-- 1. Executive KPI snapshot: Total purchases, revenue, AOV, min/max, rating
SELECT
    COUNT(*)                                AS total_purchases,
    COUNT(DISTINCT Customer_ID)             AS unique_customers,
    ROUND(SUM(Purchase_Amount_USD), 2)      AS total_revenue_usd,
    ROUND(AVG(Purchase_Amount_USD), 2)      AS avg_purchase_amount_usd,
    MIN(Purchase_Amount_USD)                AS min_purchase_usd,
    MAX(Purchase_Amount_USD)                AS max_purchase_usd,
    ROUND(AVG(Review_Rating), 2)            AS avg_review_rating
FROM customer_purchases;

-- 2. Revenue and order volume by Category
SELECT
    Category,
    COUNT(*)                                AS order_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM customer_purchases), 2) AS pct_of_orders,
    ROUND(SUM(Purchase_Amount_USD), 2)      AS total_revenue_usd,
    ROUND(SUM(Purchase_Amount_USD) * 100.0 / (SELECT SUM(Purchase_Amount_USD) FROM customer_purchases), 2) AS pct_of_revenue,
    ROUND(AVG(Purchase_Amount_USD), 2)      AS avg_order_value_usd,
    ROUND(AVG(Review_Rating), 2)            AS avg_rating
FROM customer_purchases
GROUP BY Category
ORDER BY total_revenue_usd DESC;

-- 3. Top 10 most purchased items (by order count)
SELECT
    Item_Purchased,
    Category,
    COUNT(*)                                AS order_count,
    ROUND(SUM(Purchase_Amount_USD), 2)      AS total_revenue_usd,
    ROUND(AVG(Purchase_Amount_USD), 2)      AS avg_price_usd
FROM customer_purchases
GROUP BY Item_Purchased, Category
ORDER BY order_count DESC, total_revenue_usd DESC
LIMIT 10;

-- 4. Top 10 items by total revenue
SELECT
    Item_Purchased,
    Category,
    COUNT(*)                                AS order_count,
    ROUND(SUM(Purchase_Amount_USD), 2)      AS total_revenue_usd,
    ROUND(AVG(Purchase_Amount_USD), 2)      AS avg_price_usd
FROM customer_purchases
GROUP BY Item_Purchased, Category
ORDER BY total_revenue_usd DESC
LIMIT 10;

-- 5. Sales performance by Season
SELECT
    Season,
    COUNT(*)                                AS order_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM customer_purchases), 2) AS pct_of_orders,
    ROUND(SUM(Purchase_Amount_USD), 2)      AS total_revenue_usd,
    ROUND(SUM(Purchase_Amount_USD) * 100.0 / (SELECT SUM(Purchase_Amount_USD) FROM customer_purchases), 2) AS pct_of_revenue,
    ROUND(AVG(Purchase_Amount_USD), 2)      AS avg_order_value_usd
FROM customer_purchases
GROUP BY Season
ORDER BY total_revenue_usd DESC;

-- 6. Cross-analysis: Category revenue by Season
SELECT
    Season,
    Category,
    COUNT(*)                                AS order_count,
    ROUND(SUM(Purchase_Amount_USD), 2)      AS total_revenue_usd,
    ROUND(AVG(Purchase_Amount_USD), 2)      AS avg_order_value_usd
FROM customer_purchases
GROUP BY Season, Category
ORDER BY Season, total_revenue_usd DESC;

-- 7. Payment method usage and revenue
SELECT
    Payment_Method,
    COUNT(*)                                AS order_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM customer_purchases), 2) AS pct_of_orders,
    ROUND(SUM(Purchase_Amount_USD), 2)      AS total_revenue_usd,
    ROUND(AVG(Purchase_Amount_USD), 2)      AS avg_order_value_usd
FROM customer_purchases
GROUP BY Payment_Method
ORDER BY total_revenue_usd DESC;

-- 8. Actual Payment Method vs Preferred Payment Method alignment
SELECT
    COUNT(*)                                AS total_orders,
    SUM(CASE WHEN Payment_Method = Preferred_Payment_Method THEN 1 ELSE 0 END) AS matched_preferred,
    ROUND(SUM(CASE WHEN Payment_Method = Preferred_Payment_Method THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS match_pct
FROM customer_purchases;

-- 9. Discount Applied analysis (count, revenue, AOV)
SELECT
    Discount_Applied,
    COUNT(*)                                AS order_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM customer_purchases), 2) AS pct_of_orders,
    ROUND(SUM(Purchase_Amount_USD), 2)      AS total_revenue_usd,
    ROUND(AVG(Purchase_Amount_USD), 2)      AS avg_order_value_usd,
    ROUND(AVG(Review_Rating), 2)            AS avg_rating
FROM customer_purchases
GROUP BY Discount_Applied
ORDER BY Discount_Applied DESC;

-- 10. Promo Code Used analysis (verify 1:1 overlap with Discount_Applied)
SELECT
    Discount_Applied,
    Promo_Code_Used,
    COUNT(*)                                AS order_count,
    ROUND(SUM(Purchase_Amount_USD), 2)      AS total_revenue_usd,
    ROUND(AVG(Purchase_Amount_USD), 2)      AS avg_order_value_usd
FROM customer_purchases
GROUP BY Discount_Applied, Promo_Code_Used
ORDER BY order_count DESC;

-- 11. Shipping Type preferences and average revenue
SELECT
    Shipping_Type,
    COUNT(*)                                AS order_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM customer_purchases), 2) AS pct_of_orders,
    ROUND(SUM(Purchase_Amount_USD), 2)      AS total_revenue_usd,
    ROUND(AVG(Purchase_Amount_USD), 2)      AS avg_order_value_usd,
    ROUND(AVG(Review_Rating), 2)            AS avg_rating
FROM customer_purchases
GROUP BY Shipping_Type
ORDER BY order_count DESC;

-- 12. Size & top 10 color demand
SELECT
    Size,
    COUNT(*)                                AS order_count,
    ROUND(SUM(Purchase_Amount_USD), 2)      AS total_revenue_usd,
    ROUND(AVG(Purchase_Amount_USD), 2)      AS avg_order_value_usd
FROM customer_purchases
GROUP BY Size
ORDER BY order_count DESC;

SELECT
    Color,
    COUNT(*)                                AS order_count,
    ROUND(SUM(Purchase_Amount_USD), 2)      AS total_revenue_usd
FROM customer_purchases
GROUP BY Color
ORDER BY order_count DESC
LIMIT 10;
