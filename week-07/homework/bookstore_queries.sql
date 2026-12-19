-- Hoang Thi Yen Nhi | 23070466 | INS3064 Homework 07 | 2026-12-19
-- Online bookstore. Currency: VND. Use the new Week 06 sample data.
-- Sales exclude cancelled orders. Each coauthor receives credit for all copies of a shared title.
USE bookstore_db;

-- Query 1: Show one row for each book and author pair.
SELECT b.title, b.isbn, a.full_name AS author_name
FROM books AS b
JOIN book_authors AS ba ON ba.book_id = b.book_id
JOIN authors AS a ON a.author_id = ba.author_id
ORDER BY b.book_id, a.author_id;
/* Expected output (11 rows)
| title                | isbn          | author_name    |
|----------------------|---------------|----------------|
| SQL by Example       | 9780000000118 | Nguyen Anh Son |
| SQL by Example       | 9780000000118 | Mina Patel     |
| Charts That Explain  | 9780000000125 | Le Mai Ha      |
| Street Sketches      | 9780000000132 | Aiko Mori      |
| Small Shop Finance   | 9780000000149 | Bui Van Khoi   |
| A Kitchen in Hue     | 9780000000156 | Tran Thu Ly    |
| First Steps in PHP   | 9780000000163 | Mina Patel     |
| Retail Data Lab      | 9780000000170 | Nguyen Anh Son |
| Retail Data Lab      | 9780000000170 | Bui Van Khoi   |
| Postcards from Hanoi | 9780000000187 | Le Mai Ha      |
| Postcards from Hanoi | 9780000000187 | Aiko Mori      |
*/

-- Query 2: Show each order line, newest orders first, using the checkout price.
SELECT o.order_id, c.full_name AS customer_name, o.order_date,
       b.title, i.quantity, i.quantity * i.unit_price AS line_total
FROM orders AS o
JOIN customers AS c ON c.customer_id = o.customer_id
JOIN order_items AS i ON i.order_id = o.order_id
JOIN books AS b ON b.book_id = i.book_id
ORDER BY o.order_date DESC, o.order_id DESC, b.book_id;
/* Expected output (14 rows)
| order_id | customer_name  | order_date          | title               | quantity | line_total |
|----------|----------------|---------------------|---------------------|----------|------------|
| 7        | Vu Bao Linh    | 2026-10-08 10:30:00 | SQL by Example      | 1        | 160000.00  |
| 7        | Vu Bao Linh    | 2026-10-08 10:30:00 | First Steps in PHP  | 2        | 350000.00  |
| 6        | Le Ha My       | 2026-08-07 10:30:00 | Charts That Explain | 1        | 185000.00  |
| 6        | Le Ha My       | 2026-08-07 10:30:00 | A Kitchen in Hue    | 1        | 230000.00  |
| 5        | Do Nhat Nam    | 2026-06-06 10:30:00 | Small Shop Finance  | 1        | 145000.00  |
| 5        | Do Nhat Nam    | 2026-06-06 10:30:00 | Retail Data Lab     | 1        | 250000.00  |
| 4        | Pham Khanh An  | 2026-04-05 10:30:00 | First Steps in PHP  | 1        | 175000.00  |
| 4        | Pham Khanh An  | 2026-04-05 10:30:00 | Retail Data Lab     | 1        | 250000.00  |
| 3        | Hoang Gia Minh | 2026-02-04 10:30:00 | SQL by Example      | 1        | 160000.00  |
| 3        | Hoang Gia Minh | 2026-02-04 10:30:00 | A Kitchen in Hue    | 1        | 230000.00  |
| 2        | Vu Bao Linh    | 2026-02-03 10:30:00 | Street Sketches     | 1        | 210000.00  |
| 2        | Vu Bao Linh    | 2026-02-03 10:30:00 | Small Shop Finance  | 2        | 290000.00  |
| 1        | Pham Khanh An  | 2026-01-02 10:30:00 | SQL by Example      | 2        | 300000.00  |
| 1        | Pham Khanh An  | 2026-01-02 10:30:00 | Charts That Explain | 1        | 185000.00  |
*/

-- Query 3: List each title once with its publisher and all its categories.
SELECT b.title, p.name AS publisher_name,
       GROUP_CONCAT(c.name ORDER BY c.name SEPARATOR ', ') AS category_names
FROM books AS b
JOIN publishers AS p ON p.publisher_id = b.publisher_id
LEFT JOIN book_categories AS bc ON bc.book_id = b.book_id
LEFT JOIN categories AS c ON c.category_id = bc.category_id
GROUP BY b.book_id, b.title, p.name
ORDER BY b.book_id;
/* Expected output (8 rows)
| title                | publisher_name   | category_names         |
|----------------------|------------------|------------------------|
| SQL by Example       | Lake House Press | Databases, Programming |
| Charts That Explain  | North Star Books | Business, Design       |
| Street Sketches      | Paper Grid       | Culture, Design        |
| Small Shop Finance   | River Ink        | Business               |
| A Kitchen in Hue     | River Ink        | Culture                |
| First Steps in PHP   | Lake House Press | Programming            |
| Retail Data Lab      | North Star Books | Business, Databases    |
| Postcards from Hanoi | Paper Grid       | Culture                |
*/

-- Query 4: Rank all titles by revenue, including titles with no sales.
SELECT b.title, COALESCE(SUM(s.quantity),0) AS total_quantity,
       COALESCE(SUM(s.subtotal),0) AS total_revenue
FROM books AS b
LEFT JOIN (
    SELECT i.book_id, i.quantity, i.subtotal
    FROM order_items AS i JOIN orders AS o ON o.order_id = i.order_id
    WHERE o.status <> 'cancelled'
) AS s ON s.book_id = b.book_id
GROUP BY b.book_id, b.title ORDER BY total_revenue DESC, b.book_id;
/* Expected output (8 rows)
| title                | total_quantity | total_revenue |
|----------------------|----------------|---------------|
| SQL by Example       | 4              | 620000.00     |
| First Steps in PHP   | 3              | 525000.00     |
| Retail Data Lab      | 2              | 500000.00     |
| A Kitchen in Hue     | 2              | 460000.00     |
| Small Shop Finance   | 3              | 435000.00     |
| Charts That Explain  | 2              | 370000.00     |
| Street Sketches      | 1              | 210000.00     |
| Postcards from Hanoi | 0              | 0.00          |
*/

-- Query 5: Count all orders placed and add only non-cancelled spending.
SELECT c.full_name AS customer_name, COUNT(o.order_id) AS order_count,
       SUM(CASE WHEN o.status <> 'cancelled' THEN o.total_amount ELSE 0 END) AS total_spent
FROM customers AS c
LEFT JOIN orders AS o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.full_name
ORDER BY total_spent DESC, c.customer_id;
/* Expected output (6 rows)
| customer_name  | order_count | total_spent |
|----------------|-------------|-------------|
| Vu Bao Linh    | 2           | 1010000.00  |
| Pham Khanh An  | 2           | 910000.00   |
| Le Ha My       | 1           | 415000.00   |
| Do Nhat Nam    | 1           | 395000.00   |
| Hoang Gia Minh | 1           | 390000.00   |
| Dang Thanh Lam | 0           | 0.00        |
*/

-- Query 6: Compare each catalog price with the average across the whole catalog.
SELECT title, price FROM books
WHERE price > (SELECT AVG(price) FROM books)
ORDER BY price DESC, book_id;
/* Expected output (4 rows)
| title               | price     |
|---------------------|-----------|
| Retail Data Lab     | 250000.00 |
| A Kitchen in Hue    | 230000.00 |
| Street Sketches     | 210000.00 |
| Charts That Explain | 185000.00 |
*/

-- Query 7: Find every author tied at the maximum number of copies sold.
SELECT a.full_name AS author_name, SUM(i.quantity) AS copies_sold
FROM authors AS a
JOIN book_authors AS ba ON ba.author_id = a.author_id
JOIN order_items AS i ON i.book_id = ba.book_id
JOIN orders AS o ON o.order_id = i.order_id
WHERE o.status <> 'cancelled'
GROUP BY a.author_id, a.full_name
HAVING SUM(i.quantity) = (
    SELECT MAX(t.copies)
    FROM (
        SELECT ba2.author_id, SUM(i2.quantity) AS copies
        FROM book_authors AS ba2
        JOIN order_items AS i2 ON i2.book_id = ba2.book_id
        JOIN orders AS o2 ON o2.order_id = i2.order_id
        WHERE o2.status <> 'cancelled'
        GROUP BY ba2.author_id
    ) AS t
)
ORDER BY a.author_id;
/* Expected output (1 rows)
| author_name | copies_sold |
|-------------|-------------|
| Mina Patel  | 7           |
*/

-- Query 8: Count reviews rated at least three and retain customers with more than two.
SELECT c.full_name AS customer_name, COUNT(r.review_id) AS review_count
FROM customers AS c JOIN reviews AS r ON r.customer_id = c.customer_id
WHERE r.rating >= 3
GROUP BY c.customer_id, c.full_name
HAVING COUNT(r.review_id) > 2
ORDER BY review_count DESC, c.customer_id;
/* Expected output (2 rows)
| customer_name | review_count |
|---------------|--------------|
| Pham Khanh An | 4            |
| Vu Bao Linh   | 3            |
*/

-- Query 9: Aggregate sales and reviews separately so each sale is counted once.
CREATE OR REPLACE VIEW v_book_sales_summary AS
SELECT b.title, b.isbn, p.name AS publisher_name,
       COALESCE(s.units,0) AS total_quantity,
       COALESCE(s.revenue,0) AS total_revenue,
       r.avg_rating, COALESCE(r.review_count,0) AS review_count
FROM books AS b
JOIN publishers AS p ON p.publisher_id = b.publisher_id
LEFT JOIN (
    SELECT i.book_id, SUM(i.quantity) AS units, SUM(i.subtotal) AS revenue
    FROM order_items AS i JOIN orders AS o ON o.order_id = i.order_id
    WHERE o.status <> 'cancelled'
    GROUP BY i.book_id
) AS s ON s.book_id = b.book_id
LEFT JOIN (
    SELECT book_id, ROUND(AVG(rating),2) AS avg_rating, COUNT(*) AS review_count
    FROM reviews GROUP BY book_id
) AS r ON r.book_id = b.book_id;

SELECT title, isbn, publisher_name, total_quantity, total_revenue, avg_rating, review_count
FROM v_book_sales_summary ORDER BY isbn;
/* Expected output (8 rows)
| title                | isbn          | publisher_name   | total_quantity | total_revenue | avg_rating | review_count |
|----------------------|---------------|------------------|----------------|---------------|------------|--------------|
| SQL by Example       | 9780000000118 | Lake House Press | 4              | 620000.00     | 5.00       | 1            |
| Charts That Explain  | 9780000000125 | North Star Books | 2              | 370000.00     | 4.00       | 2            |
| Street Sketches      | 9780000000132 | Paper Grid       | 1              | 210000.00     | 4.00       | 1            |
| Small Shop Finance   | 9780000000149 | River Ink        | 3              | 435000.00     | 2.50       | 2            |
| A Kitchen in Hue     | 9780000000156 | River Ink        | 2              | 460000.00     | 5.00       | 1            |
| First Steps in PHP   | 9780000000163 | Lake House Press | 3              | 525000.00     | 4.50       | 2            |
| Retail Data Lab      | 9780000000170 | North Star Books | 2              | 500000.00     | 5.00       | 1            |
| Postcards from Hanoi | 9780000000187 | Paper Grid       | 0              | 0.00          | NULL       | 0            |
*/

-- Query 10: Show all twelve months of the server's current year, including quiet months.
SELECT m.n AS month_number, MONTHNAME(DATE_ADD(MAKEDATE(YEAR(CURDATE()),1), INTERVAL (m.n - 1) MONTH)) AS month_name,
       COUNT(DISTINCT o.order_id) AS order_count,
       COALESCE(SUM(i.quantity),0) AS items_sold,
       COALESCE(SUM(i.subtotal),0) AS total_revenue
FROM (
    SELECT 1 AS n UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4
    UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8
    UNION ALL SELECT 9 UNION ALL SELECT 10 UNION ALL SELECT 11 UNION ALL SELECT 12
) AS m
LEFT JOIN orders AS o ON MONTH(o.order_date) = m.n
    AND YEAR(o.order_date) = YEAR(CURDATE()) AND o.status <> 'cancelled'
LEFT JOIN order_items AS i ON i.order_id = o.order_id
GROUP BY m.n ORDER BY m.n;
/* Expected output (12 rows, 2026 sample year)
| month_number | month_name | order_count | items_sold | total_revenue |
|--------------|------------|-------------|------------|---------------|
| 1            | January    | 1           | 3          | 485000.00     |
| 2            | February   | 2           | 5          | 890000.00     |
| 3            | March      | 0           | 0          | 0.00          |
| 4            | April      | 1           | 2          | 425000.00     |
| 5            | May        | 0           | 0          | 0.00          |
| 6            | June       | 1           | 2          | 395000.00     |
| 7            | July       | 0           | 0          | 0.00          |
| 8            | August     | 1           | 2          | 415000.00     |
| 9            | September  | 0           | 0          | 0.00          |
| 10           | October    | 1           | 3          | 510000.00     |
| 11           | November   | 0           | 0          | 0.00          |
| 12           | December   | 0           | 0          | 0.00          |
*/

