USE ecommerce_db;

-- Q1. Top 5 states
SELECT c.customer_state, COUNT(*) AS total_orders
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_state
ORDER BY total_orders DESC
LIMIT 5;

-- Q2. Payment ka tareeka
SELECT payment_type, COUNT(*) AS total_payments
FROM payments
GROUP BY payment_type
ORDER BY total_payments DESC;

-- Q3. Late delivery percentage
SELECT ROUND(AVG(DATE(order_delivered_customer_date)
           > DATE(order_estimated_delivery_date)) * 100, 2) AS late_percent
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL;