-- =============================================================================
-- FILE: create_database.sql
-- PROJECT: Customer Purchase Behaviour Analysis
-- ENGINE: SQLite 3 (compatible with standard ANSI SQL with minor type tweaks)
-- DESCRIPTION: DDL script to create the `customer_purchases` table with all
--              19 columns, constraints, and analytical indexes.
-- =============================================================================

-- Drop existing table for clean, reproducible re-runs
DROP TABLE IF EXISTS customer_purchases;

-- -----------------------------------------------------------------------------
-- TABLE: customer_purchases
-- One row per customer transaction from the Shopping Trends dataset (3,900 rows)
-- -----------------------------------------------------------------------------
CREATE TABLE customer_purchases (
    -- Unique customer/transaction identifier (1 to 3900)
    Customer_ID              INTEGER PRIMARY KEY,

    -- Customer age in years (observed range: 18–70)
    Age                      INTEGER NOT NULL CHECK (Age >= 0 AND Age <= 120),

    -- Customer gender ('Male', 'Female')
    Gender                   TEXT NOT NULL,

    -- Specific product purchased (25 unique items, e.g., 'Blouse', 'Jewelry')
    Item_Purchased           TEXT NOT NULL,

    -- Product category ('Clothing', 'Accessories', 'Footwear', 'Outerwear')
    Category                 TEXT NOT NULL,

    -- Transaction value in USD (observed range: 20–100)
    Purchase_Amount_USD      REAL NOT NULL CHECK (Purchase_Amount_USD >= 0),

    -- US state where the purchase occurred (50 states)
    Location                 TEXT NOT NULL,

    -- Product size ('S', 'M', 'L', 'XL')
    Size                     TEXT NOT NULL,

    -- Product color (25 unique colors)
    Color                    TEXT NOT NULL,

    -- Season of purchase ('Spring', 'Summer', 'Fall', 'Winter')
    Season                   TEXT NOT NULL,

    -- Customer review rating (observed range: 2.5–5.0)
    Review_Rating            REAL NOT NULL CHECK (Review_Rating >= 1.0 AND Review_Rating <= 5.0),

    -- Active subscription flag ('Yes', 'No')
    Subscription_Status      TEXT NOT NULL CHECK (Subscription_Status IN ('Yes', 'No')),

    -- Payment method used at checkout (6 methods)
    Payment_Method           TEXT NOT NULL,

    -- Shipping method selected (6 types)
    Shipping_Type            TEXT NOT NULL,

    -- Whether a discount was applied ('Yes', 'No')
    Discount_Applied         TEXT NOT NULL CHECK (Discount_Applied IN ('Yes', 'No')),

    -- Whether a promo code was used ('Yes', 'No')
    -- Note: Identical to Discount_Applied for all 3,900 rows in this dataset.
    Promo_Code_Used          TEXT NOT NULL CHECK (Promo_Code_Used IN ('Yes', 'No')),

    -- Count of customer's historical purchases (observed range: 1–50)
    Previous_Purchases       INTEGER NOT NULL CHECK (Previous_Purchases >= 0),

    -- Stated preferred payment method (6 methods)
    Preferred_Payment_Method TEXT NOT NULL,

    -- Stated purchase cadence (7 values: Weekly .. Annually)
    Frequency_of_Purchases   TEXT NOT NULL
);

-- -----------------------------------------------------------------------------
-- INDEXES
-- Speed up common WHERE, JOIN, and GROUP BY operations in analytics queries.
-- -----------------------------------------------------------------------------
CREATE INDEX IF NOT EXISTS idx_cp_category            ON customer_purchases (Category);
CREATE INDEX IF NOT EXISTS idx_cp_gender              ON customer_purchases (Gender);
CREATE INDEX IF NOT EXISTS idx_cp_season              ON customer_purchases (Season);
CREATE INDEX IF NOT EXISTS idx_cp_location            ON customer_purchases (Location);
CREATE INDEX IF NOT EXISTS idx_cp_subscription_status ON customer_purchases (Subscription_Status);
CREATE INDEX IF NOT EXISTS idx_cp_category_season     ON customer_purchases (Category, Season);
CREATE INDEX IF NOT EXISTS idx_cp_previous_purchases  ON customer_purchases (Previous_Purchases);
CREATE INDEX IF NOT EXISTS idx_cp_payment_method      ON customer_purchases (Payment_Method);
