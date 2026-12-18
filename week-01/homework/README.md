# Week 01 — Homework 01: Personal Portfolio

Hoang Thi Yen Nhi · 23070466 · INS3064

## Task
Build a personal portfolio using PHP variables, HTML5 and embedded CSS.

## Files
- [portfolio.php](portfolio.php) contains the data, page structure and styling.

## How to run
1. Save the file in `C:\xampp\htdocs\INS3064-23070466\week-01\homework\`.
2. Start Apache in XAMPP. No database is required.
3. Open [the portfolio](http://localhost/INS3064-23070466/week-01/homework/portfolio.php).
4. Reload after a minute to check the timestamp in the footer.

## What I built
The profile uses initials as a photo placeholder. Three loops display education and training, technical skills with proficiency levels, and interests. The two columns stack on smaller screens.

## What I learned
PHP can generate several HTML elements from one array. The shorthand echo tag prints a value directly into the page.

## Problems and how I solved them
The server clock may use a different time zone. The script sets Asia/Ho_Chi_Minh before calling `date('d M Y, H:i')` so that the footer shows Vietnam time at page load.

## Demo video
## Demo video
[Watch Homework 01 on YouTube](https://youtu.be/E8tclGWyhzs)
