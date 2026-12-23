-- =============================================================================
-- FILE: data_cleaning.sql
-- PROJECT: Customer Purchase Behaviour Analysis
-- DESCRIPTION: SQL data quality, completeness, uniqueness, consistency, and
--              anomaly checks on the `customer_purchases` table.
-- =============================================================================

-- 1. Total row count check (expected: 3,900)
SELECT COUNT(*) AS total_rows
FROM customer_purchases;

-- 2. NULL / empty value check across key columns
SELECT
    SUM(CASE WHEN Customer_ID IS NULL THEN 1 ELSE 0 END)              AS null_customer_id,
    SUM(CASE WHEN Age IS NULL THEN 1 ELSE 0 END)                      AS null_age,
    SUM(CASE WHEN Gender IS NULL OR TRIM(Gender) = '' THEN 1 ELSE 0 END) AS null_gender,
    SUM(CASE WHEN Item_Purchased IS NULL OR TRIM(Item_Purchased) = '' THEN 1 ELSE 0 END) AS null_item,
    SUM(CASE WHEN Category IS NULL OR TRIM(Category) = '' THEN 1 ELSE 0 END) AS null_category,
    SUM(CASE WHEN Purchase_Amount_USD IS NULL THEN 1 ELSE 0 END)      AS null_amount,
    SUM(CASE WHEN Location IS NULL OR TRIM(Location) = '' THEN 1 ELSE 0 END) AS null_location,
    SUM(CASE WHEN Season IS NULL OR TRIM(Season) = '' THEN 1 ELSE 0 END) AS null_season,
    SUM(CASE WHEN Review_Rating IS NULL THEN 1 ELSE 0 END)            AS null_rating,
    SUM(CASE WHEN Subscription_Status IS NULL THEN 1 ELSE 0 END)      AS null_subscription,
    SUM(CASE WHEN Payment_Method IS NULL THEN 1 ELSE 0 END)           AS null_payment,
    SUM(CASE WHEN Shipping_Type IS NULL THEN 1 ELSE 0 END)            AS null_shipping,
    SUM(CASE WHEN Discount_Applied IS NULL THEN 1 ELSE 0 END)         AS null_discount,
    SUM(CASE WHEN Promo_Code_Used IS NULL THEN 1 ELSE 0 END)          AS null_promo,
    SUM(CASE WHEN Previous_Purchases IS NULL THEN 1 ELSE 0 END)       AS null_prev_purchases,
    SUM(CASE WHEN Frequency_of_Purchases IS NULL THEN 1 ELSE 0 END)   AS null_frequency
FROM customer_purchases;

-- 3. Duplicate Customer_ID check (expected: 0 rows returned)
SELECT Customer_ID, COUNT(*) AS occurrences
FROM customer_purchases
GROUP BY Customer_ID
HAVING COUNT(*) > 1;

-- 4. Duplicate business record check ignoring Customer_ID (expected: 0 rows)
SELECT
    Age, Gender, Item_Purchased, Category, Purchase_Amount_USD,
    Location, Size, Color, Season, Review_Rating, Subscription_Status,
    Payment_Method, Shipping_Type, Discount_Applied, Promo_Code_Used,
    Previous_Purchases, Preferred_Payment_Method, Frequency_of_Purchases,
    COUNT(*) AS dup_count
FROM customer_purchases
GROUP BY
    Age, Gender, Item_Purchased, Category, Purchase_Amount_USD,
    Location, Size, Color, Season, Review_Rating, Subscription_Status,
    Payment_Method, Shipping_Type, Discount_Applied, Promo_Code_Used,
    Previous_Purchases, Preferred_Payment_Method, Frequency_of_Purchases
HAVING COUNT(*) > 1;

-- 5. Distinct values in key categorical columns
SELECT 'Gender' AS column_name, COUNT(DISTINCT Gender) AS unique_count, GROUP_CONCAT(DISTINCT Gender) AS distinct_values FROM customer_purchases
UNION ALL
SELECT 'Category', COUNT(DISTINCT Category), GROUP_CONCAT(DISTINCT Category) FROM customer_purchases
UNION ALL
SELECT 'Season', COUNT(DISTINCT Season), GROUP_CONCAT(DISTINCT Season) FROM customer_purchases
UNION ALL
SELECT 'Size', COUNT(DISTINCT Size), GROUP_CONCAT(DISTINCT Size) FROM customer_purchases
UNION ALL
SELECT 'Subscription_Status', COUNT(DISTINCT Subscription_Status), GROUP_CONCAT(DISTINCT Subscription_Status) FROM customer_purchases
UNION ALL
SELECT 'Discount_Applied', COUNT(DISTINCT Discount_Applied), GROUP_CONCAT(DISTINCT Discount_Applied) FROM customer_purchases
UNION ALL
SELECT 'Promo_Code_Used', COUNT(DISTINCT Promo_Code_Used), GROUP_CONCAT(DISTINCT Promo_Code_Used) FROM customer_purchases
UNION ALL
SELECT 'Payment_Method', COUNT(DISTINCT Payment_Method), GROUP_CONCAT(DISTINCT Payment_Method) FROM customer_purchases
UNION ALL
SELECT 'Shipping_Type', COUNT(DISTINCT Shipping_Type), GROUP_CONCAT(DISTINCT Shipping_Type) FROM customer_purchases
UNION ALL
SELECT 'Frequency_of_Purchases', COUNT(DISTINCT Frequency_of_Purchases), GROUP_CONCAT(DISTINCT Frequency_of_Purchases) FROM customer_purchases;

-- 6. Numeric column range & central tendency check (outlier screening)
SELECT
    'Age' AS metric, MIN(Age) AS min_val, MAX(Age) AS max_val, ROUND(AVG(Age), 2) AS avg_val
FROM customer_purchases
UNION ALL
SELECT
    'Purchase_Amount_USD', MIN(Purchase_Amount_USD), MAX(Purchase_Amount_USD), ROUND(AVG(Purchase_Amount_USD), 2)
FROM customer_purchases
UNION ALL
SELECT
    'Review_Rating', MIN(Review_Rating), MAX(Review_Rating), ROUND(AVG(Review_Rating), 2)
FROM customer_purchases
UNION ALL
SELECT
    'Previous_Purchases', MIN(Previous_Purchases), MAX(Previous_Purchases), ROUND(AVG(Previous_Purchases), 2)
FROM customer_purchases;

-- 7. Structural redundancy check: Discount_Applied vs Promo_Code_Used
SELECT
    Discount_Applied,
    Promo_Code_Used,
    COUNT(*) AS row_count
FROM customer_purchases
GROUP BY Discount_Applied, Promo_Code_Used;

-- 8. Structural coupling check: Gender vs Subscription_Status & Discount_Applied
SELECT
    Gender,
    Subscription_Status,
    Discount_Applied,
    COUNT(*) AS row_count
FROM customer_purchases
GROUP BY Gender, Subscription_Status, Discount_Applied
ORDER BY Gender, Subscription_Status, Discount_Applied;

-- 9. Leading/trailing whitespace check on text columns (expected: 0 rows)
SELECT COUNT(*) AS rows_with_whitespace
FROM customer_purchases
WHERE Gender <> TRIM(Gender)
   OR Item_Purchased <> TRIM(Item_Purchased)
   OR Category <> TRIM(Category)
   OR Location <> TRIM(Location)
   OR Season <> TRIM(Season);
