# Homework 06 — Online bookstore
Hoang Thi Yen Nhi · 23070466

## Task
Design and populate a bookstore schema in third normal form.

## Files
- [bookstore_erd.md](bookstore_erd.md) documents the attributes, keys and relationships.
- [bookstore_map.svg](bookstore_map.svg) is the diagram embedded in the ERD.
- [bookstore_db.sql](bookstore_db.sql) creates the tables, inserts fictional records and checks order totals.

## How to run
1. Preview the ERD in VS Code with Ctrl+Shift+V.
2. Start Apache and MySQL in XAMPP. Open [phpMyAdmin](http://localhost/phpmyadmin/).
3. Import the SQL file once at server level on a lab instance without an existing bookstore_db. Use a separate clean instance if the name is taken. Keep this database for Week 07.
4. Inspect books, book_authors and order_items. The final discrepancy query should return zero rows.

## What I built
The ten tables contain 6 authors, 4 publishers, 6 categories, 8 books, 11 authorship links, 12 category links, 6 customers, 7 orders, 14 order items and 10 reviews. Prices are in VND.

## What I learned
A publisher's website belongs in publishers. A book needs only the publisher key. The authorship and category links support multiple values without packing a list into one field.

## Problems and how I solved them
A catalog price may change. The order item stores the price at the time of purchase. The database generates the subtotal, and the last query compares line sums to recorded order totals.

## Demo video
[Watch Homework 06](https://youtu.be/GNrQTWiCfiI)
