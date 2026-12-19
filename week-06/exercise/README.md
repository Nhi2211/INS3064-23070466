# Exercise 06 — Database design
Hoang Thi Yen Nhi · 23070466

## Task
Model a blog, an online shop and a normalized course registration system.

## Files
[session06_exercise.sql](session06_exercise.sql) contains the three schemas, sample rows and demo queries.

## How to run
Start Apache and MySQL in XAMPP. Open [phpMyAdmin](http://localhost/phpmyadmin/) at server level. Check that w06_blog, w06_store and w06_school do not exist. Import the file once on a clean lab server. To repeat a demo, select its database and run only the SELECT under the matching Demo comment.

## What I built
| Section | Database | Result |
|---|---|---|
| A | w06_blog | Six tables. Two posts share the MySQL tag. |
| B | w06_store | Five tables. Two sketchpads at 45,000 VND each cost 90,000 VND. |
| C | w06_school | Four tables. A join returns the five original enrollment records. |

## What I learned
A composite key can represent a single relationship. Changing a catalog price should not alter the agreed price of an existing order.

## Problems and how I solved them
The source course data was already atomic. Student details depended on only one part of the key. Instructor contact details depended on the instructor. Moving each fact to its own table removed both sources of repetition.

## Demo video
[Watch Exercise 06](https://youtu.be/bSSmTXA7wkc)
