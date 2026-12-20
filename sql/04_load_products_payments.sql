USE ecommerce_db;

CREATE TABLE IF NOT EXISTS products (
  product_id VARCHAR(50) PRIMARY KEY,
  product_category_name VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS payments (
  order_id VARCHAR(50),
  payment_sequential INT,
  payment_type VARCHAR(30),
  payment_installments INT,
  payment_value DECIMAL(10,2),
  PRIMARY KEY (order_id, payment_sequential)
);

CREATE TABLE IF NOT EXISTS category_translation (
  product_category_name VARCHAR(100) PRIMARY KEY,
  category_english VARCHAR(100)
);

LOAD DATA LOCAL INFILE 'D:/Ecommerce_Project/data/olist_products_dataset.csv'
INTO TABLE products CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n' IGNORE 1 ROWS
(product_id, @cat, @a, @b, @c, @d, @e, @f, @g)
SET product_category_name = NULLIF(@cat, '');

LOAD DATA LOCAL INFILE 'D:/Ecommerce_Project/data/olist_order_payments_dataset.csv'
INTO TABLE payments
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n' IGNORE 1 ROWS
(order_id, payment_sequential, payment_type, payment_installments, @value)
SET payment_value = TRIM(TRAILING '\r' FROM @value);

LOAD DATA LOCAL INFILE 'D:/Ecommerce_Project/data/product_category_name_translation.csv'
INTO TABLE category_translation CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n' IGNORE 1 ROWS
(product_category_name, @eng)
SET category_english = TRIM(TRAILING '\r' FROM @eng);

SELECT COUNT(*) FROM products;
SELECT COUNT(*) FROM payments;
SELECT COUNT(*) FROM category_translation;