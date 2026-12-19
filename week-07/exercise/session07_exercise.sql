-- Hoang Thi Yen Nhi | 23070466 | INS3064 Exercise 07 | 2026-12-19
-- Run setup_w07.sql once before using this file.
USE shop_db_w07;

-- A1. Show the customer behind each order, regardless of status.
SELECT o.id AS order_id, o.order_date, o.status, c.full_name, c.city
FROM orders AS o
INNER JOIN customers AS c ON c.id = o.customer_id
ORDER BY o.id;

-- A2. Keep products even when no category is assigned.
SELECT p.name AS product_name, p.price, c.name AS category_name
FROM products AS p
LEFT JOIN categories AS c ON c.id = p.category_id
ORDER BY p.id;

-- A3. The unmatched category is Toys.
SELECT c.id AS category_id, c.name AS category_name
FROM categories AS c
LEFT JOIN products AS p ON p.category_id = c.id
WHERE p.id IS NULL;

-- A4. Use the price recorded at checkout.
SELECT i.order_id, p.name AS product_name, c.name AS category_name,
       i.quantity, i.unit_price, i.quantity * i.unit_price AS line_total
FROM order_items AS i
JOIN products AS p ON p.id = i.product_id
LEFT JOIN categories AS c ON c.id = p.category_id
ORDER BY i.order_id, i.id;

-- A5. Count matching order IDs, including zero for Giang Vo.
SELECT c.full_name, COUNT(o.id) AS order_count
FROM customers AS c
LEFT JOIN orders AS o ON o.customer_id = c.id
GROUP BY c.id, c.full_name
ORDER BY c.id;

-- A6. All ten products appear in at least one order, so expect no rows.
SELECT p.id AS product_id, p.name AS product_name, p.price
FROM products AS p
LEFT JOIN order_items AS i ON i.product_id = p.id
WHERE i.id IS NULL;

-- B. Report gross order value for all non-cancelled orders, including pending
-- and shipped orders. This is order value, not a measure of cash received.
-- B1. Keep empty categories and report zero for them.
SELECT c.name AS category_name,
       SUM(CASE WHEN o.status <> 'cancelled' THEN i.quantity * i.unit_price ELSE 0 END) AS total_revenue
FROM categories AS c
LEFT JOIN products AS p ON p.category_id = c.id
LEFT JOIN order_items AS i ON i.product_id = p.id
LEFT JOIN orders AS o ON o.id = i.order_id
GROUP BY c.id, c.name
ORDER BY total_revenue DESC, c.name;

-- B2. Top five customers, including zero spend if fewer than five spent money.
SELECT c.full_name, COALESCE(SUM(i.quantity * i.unit_price), 0) AS total_spent,
       COUNT(DISTINCT o.id) AS order_count
FROM customers AS c
LEFT JOIN orders AS o ON o.customer_id = c.id AND o.status <> 'cancelled'
LEFT JOIN order_items AS i ON i.order_id = o.id
GROUP BY c.id, c.full_name
ORDER BY total_spent DESC, c.id LIMIT 5;

-- B3. Average the order totals, not the individual line amounts.
SELECT c.full_name, COUNT(t.id) AS num_orders, ROUND(AVG(t.order_value),2) AS avg_order_value
FROM customers AS c
LEFT JOIN (
    SELECT o.id, o.customer_id, SUM(i.quantity * i.unit_price) AS order_value
    FROM orders AS o JOIN order_items AS i ON i.order_id = o.id
    WHERE o.status <> 'cancelled'
    GROUP BY o.id, o.customer_id
) AS t ON t.customer_id = c.id
GROUP BY c.id, c.full_name ORDER BY c.id;

-- B4. Gross order value by month.
SELECT DATE_FORMAT(o.order_date,'%Y-%m') AS month, SUM(i.quantity * i.unit_price) AS monthly_revenue
FROM orders AS o JOIN order_items AS i ON o.id = i.order_id
WHERE o.status <> 'cancelled'
GROUP BY DATE_FORMAT(o.order_date,'%Y-%m') ORDER BY month;

-- B5. Keep categories whose mean catalog price exceeds 50.
SELECT c.name AS category_name, ROUND(AVG(p.price),2) AS avg_price, COUNT(p.id) AS product_count
FROM products AS p JOIN categories AS c ON c.id = p.category_id
GROUP BY c.id, c.name HAVING AVG(p.price) > 50
ORDER BY avg_price DESC;

-- C1. Compare exact calendar neighbors. A missing or zero baseline gives NULL growth.
WITH monthly AS (
    SELECT EXTRACT(YEAR_MONTH FROM o.order_date) AS ym,
           MIN(o.order_date) AS sample_date,
           SUM(i.quantity * i.unit_price) AS revenue
    FROM orders AS o JOIN order_items AS i ON i.order_id = o.id
    WHERE o.status <> 'cancelled'
    GROUP BY EXTRACT(YEAR_MONTH FROM o.order_date)
)
SELECT DATE_FORMAT(m.sample_date,'%Y-%m') AS month, m.revenue AS monthly_revenue,
       p.revenue AS prev_month_revenue,
       ROUND(100 * (m.revenue - p.revenue) / NULLIF(p.revenue,0),1) AS growth_pct
FROM monthly AS m
LEFT JOIN monthly AS p ON p.ym = EXTRACT(YEAR_MONTH FROM DATE_SUB(m.sample_date, INTERVAL 1 MONTH))
ORDER BY m.ym;

-- C2. Every category counts, including Toys. No customer qualifies.
SELECT c.id AS customer_id, c.full_name
FROM customers AS c
JOIN orders AS o ON c.id = o.customer_id
JOIN order_items AS i ON i.order_id = o.id
JOIN products AS p ON i.product_id = p.id
WHERE o.status <> 'cancelled'
GROUP BY c.id, c.full_name
HAVING COUNT(DISTINCT p.category_id) = (SELECT COUNT(*) FROM categories)
ORDER BY c.id;
