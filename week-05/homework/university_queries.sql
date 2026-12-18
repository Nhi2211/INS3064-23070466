/*
 * INS3064 | Homework 05 | University Queries
 * Hoang Thi Yen Nhi | Student ID 23070466 | 2026-12-19
 * Expected results use the new Week 04 university_db dataset.
 */
USE university_db;

/*
 * Query 1: Student directory
 * Description: List all student fields in ID order to check the registration dataset.
 * Expected Output: All eight student records.
 */
SELECT * FROM students
ORDER BY student_id;
/*
 * Expected result
 * +------------+--------------+------------------+-----------------+--------+---------------+------+---------------+
 * | student_id | student_code | full_name        | email           | gender | date_of_birth | gpa  | department_id |
 * +------------+--------------+------------------+-----------------+--------+---------------+------+---------------+
 * | 1          | DS2401       | Nguyen Bao Chau  | s01@example.edu | Female | 2006-06-10    | 3.78 | 1             |
 * | 2          | DS2402       | Ngo Quoc Viet    | s02@example.edu | Male   | 2006-08-21    | 3.42 | 1             |
 * | 3          | DS2303       | Bui Nhat An      | s03@example.edu | Other  | 2005-04-07    | 2.95 | 1             |
 * | 4          | SC2404       | Cao Thu Uyen     | s04@example.edu | Female | 2006-03-13    | 3.24 | 2             |
 * | 5          | MK2305       | Pham Hai Dang    | s05@example.edu | Male   | 2005-01-09    | 3.51 | 3             |
 * | 6          | FN2406       | Vo Thuy Duong    | s06@example.edu | Female | 2006-09-24    | 3.86 | 4             |
 * | 7          | DE2407       | Hoang Khanh Linh | s07@example.edu | Female | 2006-07-17    | 3.18 | 5             |
 * | 8          | SC2308       | Nguyen Tien Dat  | s08@example.edu | Male   | 2005-12-11    | 2.76 | 2             |
 * +------------+--------------+------------------+-----------------+--------+---------------+------+---------------+
 * (8 rows)
 */

/*
 * Query 2: GPA filter
 * Description: Find students whose GPA exceeds 3.40.
 * Expected Output: Student codes, names and GPAs above 3.40.
 */
SELECT student_code, full_name, gpa
FROM students
WHERE gpa > 3.40
ORDER BY gpa DESC, student_code;
/*
 * Expected result
 * +--------------+-----------------+------+
 * | student_code | full_name       | gpa  |
 * +--------------+-----------------+------+
 * | FN2406       | Vo Thuy Duong   | 3.86 |
 * | DS2401       | Nguyen Bao Chau | 3.78 |
 * | MK2305       | Pham Hai Dang   | 3.51 |
 * | DS2402       | Ngo Quoc Viet   | 3.42 |
 * +--------------+-----------------+------+
 * (4 rows)
 */

/*
 * Query 3: Courses by department and credits
 * Description: Find courses worth at least three credits in Data Science or Supply Chain Management.
 * Expected Output: Qualifying courses in departments 1 and 2.
 */
SELECT course_code, title, credits, department_id
FROM courses
WHERE (department_id = 1 OR department_id = 2) AND credits >= 3
ORDER BY department_id, course_code;
/*
 * Expected result
 * +-------------+------------------------------+---------+---------------+
 * | course_code | title                        | credits | department_id |
 * +-------------+------------------------------+---------+---------------+
 * | DS110       | Introduction to Data Science | 3       | 1             |
 * | DS210       | Database Systems             | 4       | 1             |
 * | DS220       | Data Visualization           | 3       | 1             |
 * | SC130       | Inventory Planning           | 3       | 2             |
 * | SC240       | Distribution Networks        | 4       | 2             |
 * +-------------+------------------------------+---------+---------------+
 * (5 rows)
 */

/*
 * Query 4: Alphabetical directory
 * Description: Sort student names alphabetically and use the student code to break ties.
 * Expected Output: Names and student codes in ascending name order.
 */
SELECT full_name, student_code
FROM students
ORDER BY full_name ASC, student_code ASC;
/*
 * Expected result
 * +------------------+--------------+
 * | full_name        | student_code |
 * +------------------+--------------+
 * | Bui Nhat An      | DS2303       |
 * | Cao Thu Uyen     | SC2404       |
 * | Hoang Khanh Linh | DE2407       |
 * | Ngo Quoc Viet    | DS2402       |
 * | Nguyen Bao Chau  | DS2401       |
 * | Nguyen Tien Dat  | SC2308       |
 * | Pham Hai Dang    | MK2305       |
 * | Vo Thuy Duong    | FN2406       |
 * +------------------+--------------+
 * (8 rows)
 */

/*
 * Query 5: Top three recorded grades
 * Description: Rank completed enrollments by grade and resolve ties by enrollment ID.
 * Expected Output: The first three graded enrollments, excluding pending results.
 */
SELECT enrollment_id, student_id, grade AS final_grade
FROM enrollments
WHERE grade IS NOT NULL
ORDER BY grade DESC, enrollment_id ASC
LIMIT 3;
/*
 * Expected result
 * +---------------+------------+-------------+
 * | enrollment_id | student_id | final_grade |
 * +---------------+------------+-------------+
 * | 8             | 6          | 4.00        |
 * | 11            | 1          | 4.00        |
 * | 1             | 1          | 3.75        |
 * +---------------+------------+-------------+
 * (3 rows)
 */

/*
 * Query 6: Introductory courses
 * Description: Search course titles for the word Introduction.
 * Expected Output: Course codes and matching titles.
 */
SELECT course_code, title
FROM courses
WHERE title LIKE '%Introduction%'
ORDER BY course_code;
/*
 * Expected result
 * +-------------+------------------------------+
 * | course_code | title                        |
 * +-------------+------------------------------+
 * | DS110       | Introduction to Data Science |
 * | FN150       | Introduction to Finance      |
 * +-------------+------------------------------+
 * (2 rows)
 */

/*
 * Query 7: Catalog totals
 * Description: Count courses and add their credits to measure the size of the catalog.
 * Expected Output: One row showing the course count and total credits.
 */
SELECT COUNT(*) AS course_count, SUM(credits) AS total_credits
FROM courses;
/*
 * Expected result
 * +--------------+---------------+
 * | course_count | total_credits |
 * +--------------+---------------+
 * | 8            | 25            |
 * +--------------+---------------+
 * (1 row)
 */

/*
 * Query 8: Departments with multiple courses
 * Description: Count courses by department and show only departments with more than two courses.
 * Expected Output: Each qualifying department and its course count.
 */
SELECT department_id, COUNT(*) AS course_count
FROM courses
GROUP BY department_id
HAVING COUNT(*) > 2
ORDER BY department_id;
/*
 * Expected result
 * +---------------+--------------+
 * | department_id | course_count |
 * +---------------+--------------+
 * | 1             | 3            |
 * +---------------+--------------+
 * (1 row)
 */

/*
 * Query 9: Course instructors
 * Description: Match each course with its instructor using the instructor ID.
 * Expected Output: Eight courses with their instructor names.
 */
SELECT c.course_code, c.title AS course_title, i.full_name AS instructor_name
FROM courses AS c
JOIN instructors AS i ON i.instructor_id = c.instructor_id
ORDER BY c.course_code;
/*
 * Expected result
 * +-------------+------------------------------+------------------+
 * | course_code | course_title                 | instructor_name  |
 * +-------------+------------------------------+------------------+
 * | DE160       | Visual Storytelling          | Le Kim Yen       |
 * | DS110       | Introduction to Data Science | Nguyen Bich Ngoc |
 * | DS210       | Database Systems             | Pham Thanh Phong |
 * | DS220       | Data Visualization           | Nguyen Bich Ngoc |
 * | FN150       | Introduction to Finance      | Dinh Huu Nghia   |
 * | MK140       | Consumer Insights            | Do Cam Tu        |
 * | SC130       | Inventory Planning           | Vu Anh Dung      |
 * | SC240       | Distribution Networks        | Vu Anh Dung      |
 * +-------------+------------------------------+------------------+
 * (8 rows)
 */

/*
 * Query 10: Enrollment report
 * Description: Join four tables to show each student, course, semester and grade.
 * Expected Output: All sixteen registrations, including two pending grades shown as NULL.
 */
SELECT s.full_name AS student_name, c.title AS course_title,
       t.semester_name, e.grade
FROM enrollments AS e
JOIN students AS s ON s.student_id = e.student_id
JOIN courses AS c ON c.course_id = e.course_id
JOIN semesters AS t ON t.semester_id = e.semester_id
ORDER BY e.enrollment_id;
/*
 * Expected result
 * +------------------+------------------------------+---------------+-------+
 * | student_name     | course_title                 | semester_name | grade |
 * +------------------+------------------------------+---------------+-------+
 * | Nguyen Bao Chau  | Introduction to Data Science | Spring 2025   | 3.75  |
 * | Ngo Quoc Viet    | Introduction to Data Science | Spring 2025   | 3.25  |
 * | Bui Nhat An      | Introduction to Data Science | Spring 2025   | 0.00  |
 * | Cao Thu Uyen     | Inventory Planning           | Spring 2025   | 3.50  |
 * | Nguyen Bao Chau  | Visual Storytelling          | Summer 2025   | 3.50  |
 * | Pham Hai Dang    | Consumer Insights            | Summer 2025   | 3.75  |
 * | Bui Nhat An      | Introduction to Data Science | Autumn 2025   | 3.00  |
 * | Vo Thuy Duong    | Introduction to Finance      | Autumn 2025   | 4.00  |
 * | Hoang Khanh Linh | Visual Storytelling          | Autumn 2025   | 3.25  |
 * | Nguyen Tien Dat  | Inventory Planning           | Autumn 2025   | 2.75  |
 * | Nguyen Bao Chau  | Database Systems             | Spring 2026   | 4.00  |
 * | Ngo Quoc Viet    | Database Systems             | Spring 2026   | 3.50  |
 * | Cao Thu Uyen     | Distribution Networks        | Spring 2026   | 3.25  |
 * | Pham Hai Dang    | Data Visualization           | Spring 2026   | 3.50  |
 * | Nguyen Bao Chau  | Data Visualization           | Autumn 2026   | NULL  |
 * | Nguyen Tien Dat  | Distribution Networks        | Autumn 2026   | NULL  |
 * +------------------+------------------------------+---------------+-------+
 * (16 rows)
 */
