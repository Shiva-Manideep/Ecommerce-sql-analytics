USE ecommerce_db;

INSERT INTO customers (first_name, last_name, email, phone) VALUES
('Rahul', 'Sharma', 'rahul.sharma@example.com', '9876543210'),
('Priya', 'Reddy', 'priya.reddy@example.com', '9876501234'),
('Arjun', 'Patel', 'arjun.patel@example.com', '9876512345'),
('Sneha', 'Iyer', 'sneha.iyer@example.com', '9876523456');

INSERT INTO categories (category_name, description) VALUES
('Electronics', 'Mobiles, laptops, accessories'),
('Fashion', 'Clothing and accessories'),
('Home & Kitchen', 'Home appliances and kitchenware'),
('Books', 'Educational and fictional books');

INSERT INTO products (category_id, product_name, description, price, stock_quantity) VALUES
(1, 'Smartphone A1', 'Android smartphone with 6GB RAM', 15000.00, 50),
(1, 'Laptop Pro 14', '14-inch laptop for professionals', 65000.00, 20),
(2, 'Men T-Shirt', 'Cotton t-shirt size M', 599.00, 100),
(2, 'Women Jeans', 'Skinny fit denim', 1499.00, 60),
(3, 'Mixer Grinder', '500W mixer grinder', 2999.00, 30),
(3, 'Non-stick Pan', '28cm non-stick frying pan', 899.00, 80),
(4, 'SQL for Beginners', 'Book on SQL basics', 499.00, 40),
(4, 'Java in Depth', 'Advanced Java concepts', 899.00, 25);

INSERT INTO shipping_addresses (customer_id, address_line1, city, state, postal_code, country, is_default) VALUES
(1, 'Flat 101, ABC Residency', 'Hyderabad', 'Telangana', '500081', 'India', 1),
(2, '22, MG Road', 'Bengaluru', 'Karnataka', '560001', 'India', 1),
(3, '502, Lake View', 'Mumbai', 'Maharashtra', '400001', 'India', 1),
(4, '12, Park Street', 'Chennai', 'Tamil Nadu', '600001', 'India', 1);

INSERT INTO orders (customer_id, address_id, order_date, status, total_amount) VALUES
(1, 1, '2025-11-01 10:15:00', 'COMPLETED', 16599.00),
(2, 2, '2025-11-02 14:30:00', 'COMPLETED', 66599.00),
(3, 3, '2025-11-02 16:45:00', 'PENDING', 2098.00),
(4, 4, '2025-11-03 11:00:00', 'COMPLETED', 3897.00);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, line_total) VALUES
(1, 1, 1, 15000.00, 15000.00),
(1, 3, 1, 599.00, 599.00),
(2, 2, 1, 65000.00, 65000.00),
(2, 7, 1, 499.00, 499.00),
(3, 3, 1, 599.00, 599.00),
(3, 6, 1, 899.00, 899.00),
(4, 5, 1, 2999.00, 2999.00),
(4, 8, 1, 899.00, 899.00);

INSERT INTO payments (order_id, payment_date, payment_method, amount, status) VALUES
(1, '2025-11-01 10:20:00', 'UPI', 16599.00, 'SUCCESS'),
(2, '2025-11-02 14:35:00', 'CARD', 66599.00, 'SUCCESS'),
(4, '2025-11-03 11:05:00', 'COD', 3897.00, 'PENDING');
