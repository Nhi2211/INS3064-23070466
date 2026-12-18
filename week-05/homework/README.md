# Homework 05 — University queries

Hoang Thi Yen Nhi · 23070466

## Task
Write ten documented SQL queries for the university registration database.

## Files
[university_queries.sql](university_queries.sql) contains ten SELECT statements with descriptions and expected result tables.

## How to run
1. Start Apache and MySQL in XAMPP. Open [phpMyAdmin](http://localhost/phpmyadmin/).
2. Select the new Week 04 university_db with 8 students, 8 courses and 16 enrollments.
3. Paste one SELECT statement at a time into SQL and choose Go. Compare the output with the comment below the statement. The file only reads data.

## Demo video
[Watch Homework 05](https://youtu.be/-hexb4y2keA).

## What I built
| Query | Technique | Expected rows |
| --- | --- | ---: |
| 1 | All student columns | 8 |
| 2 | GPA above 3.40 | 4 |
| 3 | Department and credit conditions | 5 |
| 4 | Alphabetical order | 8 |
| 5 | Highest three recorded grades | 3 |
| 6 | Partial title search | 2 |
| 7 | Course count and credit sum | 1 |
| 8 | GROUP BY and HAVING | 1 |
| 9 | Course and instructor join | 8 |
| 10 | Four-table enrollment report | 16 |

## What I learned
A join matches related rows using keys. The same instructor can appear beside multiple courses.

## Problems and how I solved them
Pending grades are NULL. Query 5 excludes them and breaks grade ties by enrollment ID. Query 10 keeps all registrations, including the two pending grades.
