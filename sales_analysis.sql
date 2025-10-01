-- Query 1: Monthly Revenue and Order Volume
SELECT 
    strftime('%Y', order_date) AS year,
    strftime('%m', order_date) AS month,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS order_volume,
    ROUND(AVG(amount), 2) AS avg_order_value
FROM orders
GROUP BY year, month
ORDER BY year, month;

-- Query 2: Top 3 Months by Revenue
SELECT 
    strftime('%Y-%m', order_date) AS year_month,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS total_orders
FROM orders
GROUP BY year_month
ORDER BY total_revenue DESC
LIMIT 3;

-- Query 3: Monthly Product Performance
SELECT 
    strftime('%Y-%m', order_date) AS year_month,
    product_id,
    SUM(amount) AS product_revenue,
    COUNT(*) AS product_orders
FROM orders
GROUP BY year_month, product_id
ORDER BY year_month, product_revenue DESC;

-- Query 4: Revenue Growth Analysis
SELECT 
    strftime('%Y-%m', order_date) AS year_month,
    SUM(amount) AS monthly_revenue,
    LAG(SUM(amount)) OVER (ORDER BY strftime('%Y-%m', order_date)) AS previous_month_revenue,
    ROUND(
        ((SUM(amount) - LAG(SUM(amount)) OVER (ORDER BY strftime('%Y-%m', order_date))) 
        / LAG(SUM(amount)) OVER (ORDER BY strftime('%Y-%m', order_date))) * 100, 
        2
    ) AS growth_percentage
FROM orders
GROUP BY year_month
ORDER BY year_month;

-- Query 5: Product Summary
SELECT 
    product_id,
    COUNT(*) AS total_orders,
    SUM(amount) AS total_revenue,
    ROUND(AVG(amount), 2) AS avg_order_value,
    MIN(amount) AS min_order,
    MAX(amount) AS max_order
FROM orders
GROUP BY product_id
ORDER BY total_revenue DESC;