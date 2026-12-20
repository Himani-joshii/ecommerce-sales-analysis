USE ecommerce_db;

-- 1. Har status ke kitne orders?
SELECT order_status, COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;

-- 2. Delivered hai par delivery date khaali?
SELECT COUNT(*) AS missing_delivery_date
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NULL;

-- 3. Kitne products ki category nahi hai?
SELECT COUNT(*) AS missing_category
FROM products
WHERE product_category_name IS NULL;