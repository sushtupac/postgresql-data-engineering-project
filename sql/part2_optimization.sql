-- part2_optimization.sql
-- ========================================
-- QUERY OPTIMIZATION & INDEXING
-- ========================================

-- Slow Query Example
EXPLAIN ANALYZE
SELECT * FROM orders
WHERE EXTRACT(YEAR FROM order_date) = 2023;

-- Making SARGable Filter
EXPLAIN ANALYZE
SELECT * FROM orders
WHERE order_date BETWEEN '2023-01-01' AND '2023-12-31';

-- Create Index
CREATE INDEX idx_order_date ON orders(order_date);

-- Drop Index
-- DROP INDEX idx_order_date;

-- Faster Query Using Index
EXPLAIN ANALYZE
SELECT * FROM orders
WHERE order_date BETWEEN '2023-01-01' AND '2023-12-31';
