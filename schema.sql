-- E-Commerce Database Schema (MySQL)

DROP DATABASE IF EXISTS ecommerce_db;
CREATE DATABASE ecommerce_db;
USE ecommerce_db;

CREATE TABLE customers (
    customer_id      INT AUTO_INCREMENT PRIMARY KEY,
    first_name       VARCHAR(50)      NOT NULL,
    last_name        VARCHAR(50)      NOT NULL,
    email            VARCHAR(100)     NOT NULL UNIQUE,
    phone            VARCHAR(20),
    created_at       DATETIME         NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active        TINYINT(1)       NOT NULL DEFAULT 1
);

CREATE TABLE categories (
    category_id      INT AUTO_INCREMENT PRIMARY KEY,
    category_name    VARCHAR(100) NOT NULL UNIQUE,
    description      VARCHAR(255)
);

CREATE TABLE products (
    product_id       INT AUTO_INCREMENT PRIMARY KEY,
    category_id      INT          NOT NULL,
    product_name     VARCHAR(150) NOT NULL,
    description      VARCHAR(500),
    price            DECIMAL(10,2) NOT NULL,
    stock_quantity   INT          NOT NULL DEFAULT 0,
    is_active        TINYINT(1)   NOT NULL DEFAULT 1,
    created_at       DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_products_category
        FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE shipping_addresses (
    address_id       INT AUTO_INCREMENT PRIMARY KEY,
    customer_id      INT          NOT NULL,
    address_line1    VARCHAR(150) NOT NULL,
    address_line2    VARCHAR(150),
    city             VARCHAR(100) NOT NULL,
    state            VARCHAR(100),
    postal_code      VARCHAR(20),
    country          VARCHAR(100) NOT NULL,
    is_default       TINYINT(1)   NOT NULL DEFAULT 0,
    CONSTRAINT fk_addresses_customer
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE orders (
    order_id         INT AUTO_INCREMENT PRIMARY KEY,
    customer_id      INT          NOT NULL,
    address_id       INT          NOT NULL,
    order_date       DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status           VARCHAR(30)  NOT NULL DEFAULT 'PENDING',
    total_amount     DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    CONSTRAINT fk_orders_customer
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    CONSTRAINT fk_orders_address
        FOREIGN KEY (address_id) REFERENCES shipping_addresses(address_id)
);

CREATE TABLE order_items (
    order_item_id    INT AUTO_INCREMENT PRIMARY KEY,
    order_id         INT          NOT NULL,
    product_id       INT          NOT NULL,
    quantity         INT          NOT NULL,
    unit_price       DECIMAL(10,2) NOT NULL,
    line_total       DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_items_order
        FOREIGN KEY (order_id) REFERENCES orders(order_id),
    CONSTRAINT fk_items_product
        FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE payments (
    payment_id       INT AUTO_INCREMENT PRIMARY KEY,
    order_id         INT          NOT NULL,
    payment_date     DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    payment_method   VARCHAR(30)  NOT NULL,
    amount           DECIMAL(10,2) NOT NULL,
    status           VARCHAR(30)  NOT NULL DEFAULT 'SUCCESS',
    CONSTRAINT fk_payments_order
        FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

CREATE INDEX idx_orders_customer_date ON orders(customer_id, order_date);
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_order_items_order ON order_items(order_id);
