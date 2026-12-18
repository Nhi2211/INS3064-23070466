-- Hoang Thi Yen Nhi | 23070466 | INS3064 Exercise 05 | 2026-12-19
-- Use the Week 04 art shop (8 rows). All prices are in VND.
-- Run A once before B and C. Only W05 sample products are edited or removed.
USE shop_db;

-- A1. Extend the art shop with a digital tools category for mobile photography.
INSERT INTO categories (category_name, description)
SELECT 'Digital tools', 'Devices for creative work'
WHERE NOT EXISTS (SELECT 1 FROM categories WHERE category_name = 'Digital tools');

-- Insert ten examples. The unique SKU lets a second run restore the same demo values.
INSERT INTO products (sku, name, category_id, price, stock_qty, is_active) VALUES
('W05-01','iPhone 15',(SELECT category_id FROM categories WHERE category_name = 'Digital tools'),15990000,6,1),
('W05-02','Sketchbook Pro',1,125000,15,1),
('W05-03','Cotton paper',1,76000,24,1),
('W05-04','Gouache Pro',2,260000,5,1),
('W05-05','Ink set',2,142000,16,1),
('W05-06','Fan brush',3,38000,22,1),
('W05-07','Liner brush Pro',3,52000,4,1),
('W05-08','Pastel box',4,185000,11,1),
('W05-09','Drawing pen',4,22000,35,1),
('W05-10','Retired marker',4,12000,0,0)
ON DUPLICATE KEY UPDATE price = VALUES(price), stock_qty = VALUES(stock_qty), is_active = VALUES(is_active);

SELECT sku, name, price, stock_qty FROM products WHERE sku LIKE 'W05-%' ORDER BY sku;

-- A2. Filter by price, inclusive range, partial name and category.
SELECT name, price FROM products WHERE price > 100 ORDER BY price DESC, sku;
SELECT name, price FROM products WHERE price BETWEEN 50000 AND 150000 ORDER BY price, sku;
SELECT name, price FROM products WHERE name LIKE '%Pro%' ORDER BY name;
SELECT name, category_id FROM products WHERE category_id IN (1,4) ORDER BY category_id, name;

-- A3. Change only the demonstration phone.
UPDATE products SET price = 14990000, stock_qty = 9
WHERE sku = 'W05-01' AND name = 'iPhone 15';
SELECT name, price, stock_qty FROM products WHERE sku = 'W05-01';

-- A4. Delete only the discontinued zero-stock demo item. Keep the Week 04 catalog.
DELETE FROM products WHERE sku = 'W05-10' AND is_active = 0 AND stock_qty = 0;
SELECT sku, name, price, stock_qty, is_active FROM products ORDER BY sku;

-- B1. Highest prices first. SKU breaks ties consistently.
SELECT name, price FROM products ORDER BY price DESC, sku LIMIT 5;

-- B2. Page two for three-row and ten-row page sizes.
SELECT name, price FROM products ORDER BY price DESC, sku LIMIT 3 OFFSET 3;
SELECT name, price FROM products ORDER BY price DESC, sku LIMIT 10 OFFSET 10;

-- B3. Partial search.
SELECT name FROM products WHERE name LIKE '%brush%' ORDER BY name;

-- B4. Count products per category and compare price statistics.
SELECT c.category_name, COUNT(*) AS products_count,
       ROUND(AVG(p.price),2) AS avg_price, MIN(p.price) AS min_price, MAX(p.price) AS max_price
FROM categories c JOIN products p ON p.category_id = c.category_id
GROUP BY c.category_id, c.category_name ORDER BY c.category_name;

-- B5. Total value and categories with at least four active items.
SELECT SUM(price * stock_qty) AS inventory_vnd FROM products;
SELECT c.category_name, COUNT(*) AS active_items
FROM products p JOIN categories c ON c.category_id = p.category_id
WHERE p.is_active = 1
GROUP BY c.category_id, c.category_name HAVING COUNT(*) >= 4 ORDER BY c.category_name;

-- C1. Inventory value by category and overall.
SELECT c.category_name, SUM(p.price * p.stock_qty) AS value_vnd
FROM products p JOIN categories c ON c.category_id = p.category_id
GROUP BY c.category_name WITH ROLLUP;

-- C2. Classify inventory from lowest stock to highest.
SELECT name, stock_qty,
       CASE WHEN stock_qty = 0 THEN 'Out of stock'
            WHEN stock_qty < 10 THEN 'Low stock'
            ELSE 'In stock' END AS stock_status
FROM products ORDER BY stock_qty, sku;

-- C3. The session variable sets the first position. Restart at each category.
-- Run SET and SELECT together. The default starting position is 1.
SET @first_rank = 1;
SELECT category_name, name, price,
       ROW_NUMBER() OVER (PARTITION BY category_name ORDER BY price DESC, sku)
         + COALESCE(@first_rank, 1) - 1 AS price_rank
FROM (
    SELECT c.category_name, p.name, p.price, p.sku
    FROM products p JOIN categories c ON p.category_id = c.category_id
) AS catalog
ORDER BY category_name, price DESC, sku;

-- C4. Price bands in VND.
SELECT CASE WHEN price < 50000 THEN '1. Below 50000'
            WHEN price < 150000 THEN '2. 50000 to under 150000'
            ELSE '3. 150000 or more' END AS price_band,
       COUNT(*) AS item_count
FROM products GROUP BY price_band ORDER BY price_band;

-- C5. One-row inventory dashboard.
SELECT COUNT(*) AS products_count, SUM(stock_qty) AS total_units,
       SUM(price * stock_qty) AS inventory_vnd, ROUND(AVG(price),2) AS avg_price,
       SUM(CASE WHEN stock_qty < 10 THEN 1 ELSE 0 END) AS below_ten
FROM products;

-- C6. Top three products by stock value.
SELECT name, price, stock_qty, price * stock_qty AS value_vnd
FROM products ORDER BY value_vnd DESC, sku LIMIT 3;
