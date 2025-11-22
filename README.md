# E-Commerce Analytics SQL Project

This project is a **pure SQL-based e-commerce database** designed for practicing:

- Database design (MySQL)
- Normalized schema for an online store
- Joins, aggregations, GROUP BY, ORDER BY
- Analytics queries for revenue, customers, and products

## Database: `ecommerce_db`

### Includes

- `schema.sql` – Creates the database, tables, constraints and indexes  
- `data.sql` – Inserts sample data for customers, products, orders, etc.  
- `queries.sql` – Contains business/analytics queries you can run for practice  
- `erd.png` – ER diagram of the database  

## How to Run (MySQL)

1. Open a MySQL client (MySQL Workbench, CLI, DBeaver, etc.).
2. Run the schema:

   ```sql
   SOURCE schema.sql;
   ```

3. Insert sample data:

   ```sql
   SOURCE data.sql;
   ```

4. Run practice / analytics queries:

   ```sql
   SOURCE queries.sql;
   ```

You can also copy individual queries from `queries.sql` and run them one by one.

## ER Diagram

See `erd.png` for the relationship between:

- `customers`
- `shipping_addresses`
- `orders`
- `order_items`
- `products`
- `categories`
- `payments`
