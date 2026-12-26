-- SQLite-compatible business analysis queries.
-- Load outputs/cleaned data into a table named sales_transactions.

-- 1. Total revenue
SELECT SUM(revenue) AS total_revenue FROM sales_transactions;

-- 2. Revenue by country
SELECT country, SUM(revenue) AS revenue FROM sales_transactions GROUP BY country ORDER BY revenue DESC;

-- 3. Product revenue
SELECT product, SUM(revenue) AS revenue, SUM(quantity) AS units FROM sales_transactions GROUP BY product ORDER BY revenue DESC;

-- 4. Monthly revenue
SELECT strftime('%Y-%m', order_date) AS month, SUM(revenue) AS revenue FROM sales_transactions GROUP BY month ORDER BY month;

-- 5. Valid order count
SELECT COUNT(DISTINCT order_id) AS valid_orders FROM sales_transactions WHERE quantity > 0 AND unit_price > 0;

-- 6. AOV: aggregate to order level first; do not average line revenue.
WITH order_totals AS (SELECT order_id, SUM(revenue) AS order_revenue FROM sales_transactions GROUP BY order_id)
SELECT AVG(order_revenue) AS average_order_value FROM order_totals;

-- 7. Top-performing products
SELECT product, SUM(revenue) AS revenue FROM sales_transactions GROUP BY product ORDER BY revenue DESC LIMIT 10;

-- 8. GROUP BY/HAVING: markets with meaningful scale
SELECT country, COUNT(DISTINCT order_id) AS orders, SUM(revenue) AS revenue
FROM sales_transactions GROUP BY country HAVING COUNT(DISTINCT order_id) >= 100 ORDER BY revenue DESC;

-- 9. Join order-level and country-level summaries
WITH orders AS (SELECT order_id, country, SUM(revenue) AS order_revenue FROM sales_transactions GROUP BY order_id, country),
country_summary AS (SELECT country, SUM(order_revenue) AS revenue FROM orders GROUP BY country)
SELECT o.order_id, o.country, o.order_revenue, c.revenue AS country_revenue
FROM orders o JOIN country_summary c ON o.country=c.country ORDER BY o.order_revenue DESC;
