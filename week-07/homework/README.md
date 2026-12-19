# Homework 07 — Online bookstore queries
Hoang Thi Yen Nhi · 23070466

## Task
Analyze the Week 06 bookstore using joins, aggregates, subqueries, a view and a monthly report.

## Files
[bookstore_queries.sql](bookstore_queries.sql) includes ten numbered queries and expected results from the Week 06 sample.

## How to run
1. Open [phpMyAdmin](http://localhost/phpmyadmin/) and select the new Week 06 bookstore_db. It should contain eight books and seven orders. Use the [Week 06 setup](../../week-06/homework/bookstore_db.sql) only if this schema has not yet been created.
2. Run the numbered statements in the SQL tab. Query 9 creates or replaces v_book_sales_summary, then reads it. Run both statements for that demonstration.
3. Compare each result with its comment. Query 10 uses the database server's current year. Its examples use 2026. With the same seed data in another year all twelve rows will show zero.

## What I built
| Query | Result | Rows |
|---|---|---:|
| 1 | Book and author pairs | 11 |
| 2 | Order lines | 14 |
| 3 | Publisher and genres by title | 8 |
| 4 | Sales by book | 8 |
| 5 | Customers including those with no orders | 6 |
| 6 | Above-average prices | 4 |
| 7 | Best-selling author, including ties | 1 |
| 8 | Customers with over two qualifying reviews | 2 |
| 9 | Sales and review view | 8 |
| 10 | Monthly totals | 12 |

## What I learned
Sales, the summary view and the 2026 monthly report agree on 3,120,000 VND. Each coauthor is credited with all copies of a shared title. Sales exclude cancelled orders.

## Problems and how I solved them
Joining order lines to individual reviews directly could multiply rows. Query 9 groups them separately by book before joining. The report keeps books without sales and displays NULL when there is no average rating.

## Demo video
[Watch Homework 07](https://youtu.be/XDyiEo_x5j4).
