USE ecommerce_db;

SELECT DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS month,
       SUM(oi.price) AS revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY month
ORDER BY revenue DESC
LIMIT 3;