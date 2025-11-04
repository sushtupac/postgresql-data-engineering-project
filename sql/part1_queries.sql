-- part1_queries.sql
-- ========================================
-- ADVANCED SQL OPERATIONS
-- ========================================

-- Subquery Example: Customers active in last 30 days
SELECT name, email
FROM customers
WHERE customer_id IN (
    SELECT customer_id FROM orders
    WHERE order_date > current_date - interval '30 days'
)
AND customer_id IN (
    SELECT customer_id FROM payments
    WHERE payment_date > current_date - interval '30 days'
);

-- CTE Example
WITH recent_customers AS (
    SELECT customer_id FROM orders
    WHERE order_date > current_date - interval '30 days'
    INTERSECT
    SELECT customer_id FROM payments
    WHERE payment_date > current_date - interval '30 days'
)
SELECT name, email FROM customers
WHERE customer_id IN (SELECT customer_id FROM recent_customers);

-- Window Function Examples
SELECT *, row_number() OVER (PARTITION BY customer_id ORDER BY order_date DESC) AS rn
FROM orders;

SELECT product_id, RANK() OVER(ORDER BY SUM(quantity) DESC) AS rank
FROM order_items GROUP BY product_id;

SELECT product_id, DENSE_RANK() OVER(ORDER BY SUM(quantity) DESC) AS dense_rank
FROM order_items GROUP BY product_id;

-- Lead & Lag Functions
SELECT customer_id, order_date,
    LAG(order_date) OVER (PARTITION BY customer_id ORDER BY order_date) AS previous_order,
    LEAD(order_date) OVER (PARTITION BY customer_id ORDER BY order_date) AS next_order
FROM orders;

-- First Value
SELECT order_id, customer_id, order_date,
    FIRST_VALUE(order_date) OVER (PARTITION BY customer_id ORDER BY order_date) AS first_order
FROM orders;

-- JSON and Array Operations
CREATE TABLE customer_profiles (
    customer_id INT PRIMARY KEY,
    preferences JSONB,
    tags TEXT[]
);

INSERT INTO customer_profiles (customer_id, preferences, tags)
VALUES
(2, '{"interests":["books", "electronics", "games"],"settings": {"notifications": true, "theme":"dark"}}', ARRAY['vip', 'newsletter']);

SELECT * FROM customer_profiles
WHERE preferences -> 'settings' ->> 'theme' = 'dark';

SELECT * FROM customer_profiles
WHERE 'vip' = ANY(tags);

SELECT customer_id, jsonb_array_elements(preferences->'interests') AS interests
FROM customer_profiles;
