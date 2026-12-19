# Week 07 — Advanced SQL
Hoang Thi Yen Nhi · 23070466 · INS3064

| Assignment | Source | Video |
|---|---|---|
| Exercise 07 | [Shop joins and reports](exercise/) | https://youtu.be/3EIldFMK8jo |
| Homework 07 | [Advanced bookstore queries](homework/) | [Watch Homework 07](https://youtu.be/XDyiEo_x5j4) |

## Run order
1. Import [the lab setup](exercise/setup_w07.sql) once into a fresh schema. It creates shop_db_w07 to preserve the earlier shop_db.
2. Run [the exercise](exercise/session07_exercise.sql) against shop_db_w07.
3. Run [the homework](homework/bookstore_queries.sql) against the Week 06 bookstore_db.

## Three takeaways
- COUNT of a matching key returns zero for an unmatched row in a left join.
- Aggregating sales and reviews separately avoids duplicate revenue.
- Starting with a calendar keeps months with no orders visible.
