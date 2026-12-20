USE ecommerce_db;

-- Q1. Total orders, revenue aur average order value
SELECT COUNT(DISTINCT o.order_id) AS total_orders,
       SUM(oi.price) AS total_revenue,
       ROUND(SUM(oi.price) / COUNT(DISTINCT o.order_id), 2) AS avg_order_value
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered';

-- Q2. Har mahine ki sales
SELECT DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS month,
       SUM(oi.price) AS revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY month
ORDER BY month;

-- Q3. Top 10 categories
SELECT COALESCE(t.category_english, p.product_category_name, 'Unknown') AS category,
       SUM(oi.price) AS revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
LEFT JOIN category_translation t
       ON p.product_category_name = t.product_category_name
WHERE o.order_status = 'delivered'
GROUP BY category
ORDER BY revenue DESC
LIMIT 10;