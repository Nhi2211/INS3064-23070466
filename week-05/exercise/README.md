# Exercise 05 — Shop operations and inventory reports

Hoang Thi Yen Nhi · 23070466

## Task
Practice CRUD, filtering, pagination and reporting with the Week 04 art shop.

## Files
[session05_exercise.sql](session05_exercise.sql) contains sections A, B and C.

## How to run
1. Start Apache and MySQL in XAMPP. Open [phpMyAdmin](http://localhost/phpmyadmin/).
2. Select the Week 04 shop_db with 8 products and 4 categories. Work on a local lab copy. No database reset is needed.
3. Open SQL and run the statements in order. For a quick setup, import the entire file once, then replay individual SELECT statements. Keep the SET and SELECT in C3 together.
4. A1 inserts ten W05 products or restores their example values on another run. A3 updates the phone. A4 deletes only the retired W05 marker. Existing Week 04 products stay in the catalog.

## Demo video
[Watch Exercise 05](https://youtu.be/HKEHjctGigI).

## What I built
- A: ten sample products, price and name filters, a targeted update and a targeted deletion.
- B: price sorting, two page sizes, partial searches, category statistics and HAVING.
- C: category stock values, stock labels, rankings, price bands, a dashboard and the top three inventory values.

## Expected results
- A ends with 17 products. The phone has 9 units at 14,990,000 VND each.
- B1 returns 5 rows. B2 starts its three-row page with Pastel box.
- C5 returns 17 products, 256 units and 152,759,000 VND of inventory. Six items have fewer than ten units.
- C6 lists iPhone 15, Ink set and A4 watercolor pad in that order.

## What I learned
The highest unit price and the highest total stock value answer different questions. C6 multiplies unit price by quantity before sorting.

## Problems and how I solved them
The Week 04 catalog already has one inactive product. I used a specific SKU with the inactive and zero-stock conditions to protect that original record.
