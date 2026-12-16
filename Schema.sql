-- E-Commerce Analytics Hub - Database Schema
-- Created for MySQL Workbench
-- Dataset: Online Retail II (UCI Machine Learning Repository)

-- ============================================
-- 1. CUSTOMER DIMENSION TABLE
-- ============================================
DROP DATABASE ecommerce_db;
CREATE DATABASE ecommerce_db;
CREATE DATABASE IF NOT EXISTS ecommerce_db;
USE ecommerce_db;
CREATE TABLE IF NOT EXISTS customers (
    customer_id VARCHAR(20) PRIMARY KEY,
    country VARCHAR(50),
    customer_segment VARCHAR(30),
    customer_tenure_days INT DEFAULT 0,
    INDEX idx_country (country),
    INDEX idx_segment (customer_segment)
);

-- ============================================
-- 2. PRODUCT DIMENSION TABLE
-- ============================================
CREATE TABLE IF NOT EXISTS products (
    stock_code VARCHAR(20) PRIMARY KEY,
    product_name TEXT,
    product_category VARCHAR(50),
    unit_price DECIMAL(10,2),
    is_gift BOOLEAN DEFAULT FALSE,
    INDEX idx_category (product_category),
    INDEX idx_price (unit_price)
);

-- ============================================
-- 3. TRANSACTION FACT TABLE
-- ============================================
CREATE TABLE IF NOT EXISTS transactions (
    transaction_id VARCHAR(50) PRIMARY KEY,
    customer_id VARCHAR(20),
    stock_code VARCHAR(20),
    quantity INT,
    unit_price DECIMAL(10,2),
    transaction_date DATETIME,
    invoice_no VARCHAR(20),
    country VARCHAR(50),
    revenue DECIMAL(12,2),
    transaction_month VARCHAR(7),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (stock_code) REFERENCES products(stock_code),
    INDEX idx_customer_date (customer_id, transaction_date),
    INDEX idx_product_date (stock_code, transaction_date),
    INDEX idx_date (transaction_date),
    INDEX idx_revenue (revenue),
    INDEX idx_country (country)
);

-- ============================================
-- 4. MARKETING CAMPAIGNS TABLE
-- Note: Simulated campaigns based on transaction dates
-- ============================================
CREATE TABLE IF NOT EXISTS marketing_campaigns (
    campaign_id INT PRIMARY KEY AUTO_INCREMENT,
    campaign_name VARCHAR(100),
    channel VARCHAR(50),
    start_date DATE,
    end_date DATE,
    budget DECIMAL(12,2),
    target_segment VARCHAR(30),
    INDEX idx_channel (channel),
    INDEX idx_dates (start_date, end_date),
    INDEX idx_segment (target_segment)
);

-- ============================================
-- 5. CAMPAIGN RESPONSE FACT TABLE
-- ============================================
CREATE TABLE IF NOT EXISTS campaign_response (
    response_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id VARCHAR(20),
    campaign_id INT,
    response_date DATE,
    purchase_amount DECIMAL(10,2),
    conversion BOOLEAN,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (campaign_id) REFERENCES marketing_campaigns(campaign_id),
    INDEX idx_customer_campaign (customer_id, campaign_id),
    INDEX idx_response_date (response_date)
);

-- ============================================
-- INSERT SAMPLE MARKETING CAMPAIGNS (Simulated)
-- ============================================
INSERT INTO marketing_campaigns (campaign_name, channel, start_date, end_date, budget, target_segment) VALUES
('Holiday_Sale_2011', 'Email', '2011-11-15', '2011-12-31', 15000.00, 'High_Value'),
('BlackFriday_2011', 'Social_Media', '2011-11-25', '2011-11-30', 25000.00, 'All'),
('Summer_Promo_2011', 'Display_Ads', '2011-06-01', '2011-08-31', 10000.00, 'Medium_Value'),
('NewCustomer_2010', 'Email', '2010-03-01', '2010-06-30', 5000.00, 'New_Customers'),
('VIP_Membership_2011', 'Email', '2011-07-01', '2011-12-31', 8000.00, 'High_Value');

-- ============================================
-- VIEW: Customer Revenue Summary
-- ============================================
CREATE OR REPLACE VIEW customer_revenue_summary AS
SELECT
    c.customer_id,
    c.country,
    COUNT(t.transaction_id) as total_transactions,
    SUM(t.revenue) as total_revenue,
    AVG(t.revenue) as avg_order_value,
    MAX(t.transaction_date) as last_purchase_date,
    DATEDIFF(CURDATE(), MAX(t.transaction_date)) as days_since_last_purchase
FROM customers c
LEFT JOIN transactions t ON c.customer_id = t.customer_id
GROUP BY c.customer_id, c.country;

-- ============================================
-- VIEW: Product Performance Summary
-- ============================================
CREATE OR REPLACE VIEW product_performance_summary AS
SELECT
    p.stock_code,
    p.product_name,
    p.product_category,
    COUNT(t.transaction_id) as transaction_count,
    SUM(t.quantity) as total_quantity,
    SUM(t.revenue) as total_revenue,
    AVG(t.unit_price * t.quantity) as avg_transaction_value,
    p.unit_price as base_price
FROM products p
LEFT JOIN transactions t ON p.stock_code = t.stock_code
WHERE t.quantity > 0  -- Exclude returns/gift cards
GROUP BY p.stock_code, p.product_name, p.product_category, p.unit_price;

-- ============================================
-- VIEW: Monthly Revenue Dashboard
-- ============================================
CREATE OR REPLACE VIEW monthly_revenue_dashboard AS
SELECT
    DATE_FORMAT(transaction_date, '%Y-%m') as month,
    country,
    COUNT(DISTINCT customer_id) as unique_customers,
    COUNT(transaction_id) as total_transactions,
    SUM(revenue) as total_revenue,
    AVG(revenue) as avg_revenue_per_transaction,
    SUM(CASE WHEN quantity < 0 THEN revenue ELSE 0 END) as returns_value
FROM transactions
GROUP BY DATE_FORMAT(transaction_date, '%Y-%m'), country
ORDER BY month DESC;

-- ============================================
-- INDEXES FOR QUERY PERFORMANCE
-- ============================================
CREATE INDEX idx_trans_date_revenue ON transactions(transaction_date, revenue);
CREATE INDEX idx_trans_cust_date ON transactions(customer_id, transaction_date);
CREATE INDEX idx_prod_cat ON products(product_category);

SELECT COUNT(*) AS total_customers FROM customers;
SELECT COUNT(*) AS total_transactions FROM transactions;
SELECT COUNT(*) AS total_products FROM products;