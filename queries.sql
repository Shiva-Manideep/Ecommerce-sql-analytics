USE ecommerce_db;

SELECT p.product_id,
       p.product_name,
       c.category_name,
       p.price,
       p.stock_quantity
FROM products p
JOIN categories c ON p.category_id = c.category_id
WHERE p.is_active = 1;

SELECT o.order_id,
       o.order_date,
       o.status,
       o.total_amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE c.email = 'rahul.sharma@example.com';

SELECT p.product_id,
       p.product_name,
       SUM(oi.quantity) AS total_sold
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_sold DESC
LIMIT 5;

SELECT c.category_name,
       SUM(oi.line_total) AS revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN categories c ON p.category_id = c.category_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.status = 'COMPLETED'
GROUP BY c.category_name
ORDER BY revenue DESC;

SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS year_month,
       SUM(o.total_amount) AS total_revenue
FROM orders o
WHERE o.status = 'COMPLETED'
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY year_month;

SELECT c.customer_id,
       CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
       SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.status = 'COMPLETED'
GROUP BY c.customer_id, customer_name
ORDER BY total_spent DESC
LIMIT 3;

SELECT o.order_id,
       o.order_date,
       o.total_amount,
       p.status AS payment_status
FROM orders o
LEFT JOIN payments p ON o.order_id = p.order_id
WHERE p.status = 'PENDING' OR p.payment_id IS NULL;

SELECT product_id,
       product_name,
       stock_quantity
FROM products
WHERE stock_quantity < 20
ORDER BY stock_quantity ASC;

SELECT c.customer_id,
       CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
       COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, customer_name
ORDER BY total_orders DESC;

SELECT AVG(total_amount) AS avg_order_value
FROM orders
WHERE status = 'COMPLETED';
