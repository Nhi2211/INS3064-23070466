# Exercise 07 — Advanced SQL
Hoang Thi Yen Nhi · 23070466

## Task
Answer six shop questions, produce five aggregate reports and solve two advanced reporting problems.

## Files
- [setup_w07.sql](setup_w07.sql) creates a separate lab schema with the Session 07 sample transactions. The database name and sample email domain differ from the handbook to preserve earlier work and use example addresses.
- [session07_exercise.sql](session07_exercise.sql) contains all thirteen queries.

## How to run
Start Apache and MySQL in XAMPP. In [phpMyAdmin](http://localhost/phpmyadmin/), use server-level Import for setup_w07.sql once. Select shop_db_w07 and run each numbered query in SQL. For C1 select the entire statement starting at WITH. The setup needs a new schema name. If the same lab is already installed, skip setup.

## What I built
| Section | Results in query order |
|---|---|
| A1–A6 | 10, 10, 1, 16, 6, 0 rows |
| B1–B5 | 5, 5, 6, 4, 2 rows |
| C1–C2 | 4, 0 rows |

A counts all recorded orders. B and C exclude cancelled orders and count pending and shipped orders toward gross order value. The monthly amounts from the supplied line items are 1390, 2200, 1015 and 125 for September through December 2024. These differ from the illustrative handbook totals.

## What I learned
A5 includes Giang Vo with zero orders. B5 filters category averages after grouping. C1 has no prior month for September, so its growth is NULL.

## Problems and how I solved them
A6 is empty because each product occurs in an order line. C2 is empty because Toys has no products, so no one has bought from all five categories.

## Demo video
https://youtu.be/3EIldFMK8jo.
