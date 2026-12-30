USE ecommerce_db;

-- Query 1 - Top 10 Selling Products:
SELECT p.product_name, SUM(t.quantity) AS total_qty, SUM(t.revenue) AS total_revenue
FROM transactions t
JOIN products p ON t.stock_code = p.stock_code
GROUP BY p.product_name
ORDER BY total_revenue DESC
LIMIT 10;


-- Query 2 - Month-wise Revenue:
SELECT transaction_month, SUM(revenue) AS monthly_revenue, COUNT(DISTINCT invoice_no) AS total_orders
FROM transactions
GROUP BY transaction_month
ORDER BY transaction_month;

-- Query 3 - Customer Segment wise Revenue:
SELECT c.customer_segment, COUNT(DISTINCT c.customer_id) AS total_customers, SUM(t.revenue) AS total_revenue
FROM customers c
JOIN transactions t ON c.customer_id = t.customer_id
GROUP BY c.customer_segment
ORDER BY total_revenue DESC;

-- Query 4 - Top 5 Countries:
SELECT country, SUM(revenue) AS total_revenue
FROM transactions
GROUP BY country
ORDER BY total_revenue DESC
LIMIT 5;

-- 5. Total Revenue
SELECT SUM(revenue) as total_revenue FROM transactions;

-- 6. Unique Customers
SELECT COUNT(DISTINCT customer_id) as total_customers FROM transactions;

-- 7. Total Orders
SELECT COUNT(DISTINCT invoice_no) as total_orders FROM transactions;

-- 8. Top Product by Revenue
SELECT p.product_name, SUM(t.revenue) as revenue
FROM transactions t
JOIN products p ON t.stock_code = p.stock_code
GROUP BY p.product_name
ORDER BY revenue DESC
LIMIT 1;

-- 9. Monthly Revenue Trend
SELECT transaction_month, SUM(revenue) as monthly_revenue
FROM transactions
GROUP BY transaction_month
ORDER BY transaction_month;

-- 10. Average order value
SELECT ROUND(SUM(revenue) / COUNT(DISTINCT invoice_no), 2) AS avg_order_value
FROM transactions;

-- 11. Repeat customers
SELECT COUNT(*) AS repeat_customers
FROM (
    SELECT customer_id
    FROM transactions
    GROUP BY customer_id
    HAVING COUNT(DISTINCT invoice_no) > 1
) t;

-- 12. Top 10 products by revenue
SELECT p.product_name, ROUND(SUM(t.revenue), 2) AS revenue
FROM transactions t
JOIN products p ON t.stock_code = p.stock_code
GROUP BY p.product_name
ORDER BY revenue DESC
LIMIT 10;
