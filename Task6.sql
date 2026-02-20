CREATE DATABASE online_sales;
USE online_sales;
CREATE TABLE orders (
    order_id INT,
    order_date DATE,
    ship_mode VARCHAR(50),
    segment VARCHAR(50),
    country VARCHAR(50),
    city VARCHAR(50),
    state VARCHAR(50),
    postal_code INT,
    region VARCHAR(50),
    category VARCHAR(50),
    sub_category VARCHAR(50),
    product_id VARCHAR(50),
    cost_price DECIMAL(10,2),
    list_price DECIMAL(10,2),
    quantity INT,
    discount_percent DECIMAL(5,2)
);
SELECT 
    EXTRACT(MONTH FROM order_date) AS month
FROM orders;
SELECT 
    EXTRACT(YEAR FROM order_date) AS year,
    EXTRACT(MONTH FROM order_date) AS month
FROM orders
GROUP BY year, month;
SELECT 
    EXTRACT(YEAR FROM order_date) AS year,
    EXTRACT(MONTH FROM order_date) AS month,
    SUM(list_price * quantity * (1 - discount_percent/100)) AS total_revenue
FROM orders
GROUP BY year, month;
SELECT 
    EXTRACT(YEAR FROM order_date) AS year,
    EXTRACT(MONTH FROM order_date) AS month,
    SUM(list_price * quantity * (1 - discount_percent/100)) AS total_revenue,
    COUNT(DISTINCT order_id) AS order_volume
FROM orders
GROUP BY year, month;
SELECT 
    EXTRACT(YEAR FROM order_date) AS year,
    EXTRACT(MONTH FROM order_date) AS month,
    SUM(list_price * quantity * (1 - discount_percent/100)) AS total_revenue,
    COUNT(DISTINCT order_id) AS order_volume
FROM orders
GROUP BY year, month
ORDER BY year, month;
SELECT 
    EXTRACT(YEAR FROM order_date) AS year,
    EXTRACT(MONTH FROM order_date) AS month,
    SUM(list_price * quantity * (1 - discount_percent/100)) AS total_revenue,
    COUNT(DISTINCT order_id) AS order_volume
FROM orders
WHERE EXTRACT(YEAR FROM order_date) = 2023
GROUP BY year, month
ORDER BY year, month;