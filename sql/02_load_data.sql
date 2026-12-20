SET GLOBAL local_infile = 1;
USE ecommerce_db;

LOAD DATA LOCAL INFILE 'D:/Ecommerce_Project/data/olist_orders_dataset.csv'
INTO TABLE orders
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(order_id, customer_id, order_status, order_purchase_timestamp,
 @approved, @carrier, @delivered, @estimated)
SET
 order_approved_at = NULLIF(@approved, ''),
 order_delivered_carrier_date = NULLIF(@carrier, ''),
 order_delivered_customer_date = NULLIF(@delivered, ''),
 order_estimated_delivery_date = NULLIF(TRIM(TRAILING '\r' FROM @estimated), '');

SELECT COUNT(*) FROM orders;