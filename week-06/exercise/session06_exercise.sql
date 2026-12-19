-- Hoang Thi Yen Nhi | 23070466 | INS3064 Exercise 06 | 2026-12-19
-- Import once on a clean lab server. Each section uses its own database.
SET NAMES utf8mb4;

-- A. Blog: users write articles and comments. Tags can be reused.
CREATE DATABASE w06_blog CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE w06_blog;

CREATE TABLE blog_users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(150) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(80) NOT NULL UNIQUE,
    slug VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE posts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    category_id INT,
    title VARCHAR(180) NOT NULL,
    slug VARCHAR(200) NOT NULL UNIQUE,
    body TEXT NOT NULL,
    status ENUM('draft','published') NOT NULL DEFAULT 'draft',
    published_at DATETIME DEFAULT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES blog_users(id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE comments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    post_id INT NOT NULL,
    user_id INT,
    body TEXT NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (post_id) REFERENCES posts(id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (user_id) REFERENCES blog_users(id) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE tags (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(60) NOT NULL UNIQUE,
    slug VARCHAR(80) NOT NULL UNIQUE
) ENGINE=InnoDB;

-- The pair is unique, so a tag cannot be added twice to the same post.
CREATE TABLE post_tags (
    post_id INT NOT NULL,
    tag_id INT NOT NULL,
    PRIMARY KEY (post_id, tag_id),
    FOREIGN KEY (post_id) REFERENCES posts(id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (tag_id) REFERENCES tags(id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Random demo secrets were discarded after hashing.
INSERT INTO blog_users (username,email,password_hash) VALUES
('mai','mai@example.org','scrypt$16384$8$1$f4c26cc2f505babdf7aab00650e212ed$cb71451b99d6a9bd8ea270944de32c05e8565dda9a806beda653ec701d4a209f'),('tung','tung@example.org','scrypt$16384$8$1$8e5ad8f806b8c961fa24e53c18c0f0f9$ae77f95214713af097840e199f3a2af972ba4eac93a59bbd477e500eaac6492c');
INSERT INTO categories (name,slug) VALUES ('Development','development'),('Design','design');
INSERT INTO posts (user_id,category_id,title,slug,body,status,published_at) VALUES
(1,1,'My first query','first-query','How to select a book by title.','published',CURRENT_TIMESTAMP),
(2,2,'Drawing a data model','data-model','A diagram for our class blog.','published',CURRENT_TIMESTAMP);
INSERT INTO comments (post_id,user_id,body) VALUES (1,2,'Could you add a join example?');
INSERT INTO tags (name,slug) VALUES ('SQL','sql'),('Design','design'),('MySQL','mysql');
INSERT INTO post_tags VALUES (1,1),(1,3),(2,2),(2,3);

-- Demo A: two posts share MySQL.
SELECT p.title, t.name AS tag
FROM posts p JOIN post_tags pt ON pt.post_id = p.id
JOIN tags t ON t.id = pt.tag_id ORDER BY p.id, t.id;

-- B. Orders: current catalog prices can change after checkout.
CREATE DATABASE w06_store CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE w06_store;

CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(20),
    address VARCHAR(240) NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(80) NOT NULL UNIQUE,
    parent_id INT DEFAULT NULL,
    FOREIGN KEY (parent_id) REFERENCES categories(id) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    category_id INT NOT NULL,
    name VARCHAR(120) NOT NULL,
    description TEXT,
    price DECIMAL(10,2) NOT NULL CHECK (price > 0),
    stock_quantity INT NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    status ENUM('pending','processing','shipped','delivered','cancelled') NOT NULL DEFAULT 'pending',
    total_amount DECIMAL(10,2) NOT NULL CHECK (total_amount >= 0),
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_customer (customer_id),
    INDEX idx_status (status),
    FOREIGN KEY (customer_id) REFERENCES customers(id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price DECIMAL(10,2) NOT NULL CHECK (unit_price > 0),
    UNIQUE (order_id,product_id),
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

INSERT INTO customers (full_name,email,phone,address) VALUES ('Ha Le','ha@example.org','0000000000','Hanoi');
INSERT INTO categories (name) VALUES ('Stationery');
INSERT INTO categories (name,parent_id) VALUES ('Paper',1),('Pens',1);
INSERT INTO products (category_id,name,description,price,stock_quantity) VALUES
(2,'Sketchpad','A5, 60 sheets',55000,18),(3,'Gel pen','Black ink',12000,40);
INSERT INTO orders (customer_id,status,total_amount) VALUES (1,'delivered',114000);
INSERT INTO order_items (order_id,product_id,quantity,unit_price) VALUES (1,1,2,45000),(1,2,2,12000);

-- Demo B: compare today's price with the amount paid in VND.
SELECT p.name, p.price AS current_price, oi.unit_price AS purchase_price,
       oi.quantity, oi.quantity * oi.unit_price AS line_total
FROM order_items oi JOIN products p ON p.id = oi.product_id ORDER BY oi.id;

-- C. Normalize the five rows supplied in the exercise.
-- 1NF: All original cells are atomic.
-- 2NF: Student details depend on student_id alone and course details on course_code alone.
-- 3NF: Instructor contact details belong to the instructor, not to each course.
-- The supplied key permits one enrollment per student/course pair in this example.
CREATE DATABASE w06_school CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE w06_school;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    student_email VARCHAR(150) NOT NULL UNIQUE
) ENGINE=InnoDB;
CREATE TABLE instructors (
    instructor_id INT AUTO_INCREMENT PRIMARY KEY,
    instructor_name VARCHAR(100) NOT NULL,
    instructor_email VARCHAR(150) NOT NULL UNIQUE
) ENGINE=InnoDB;
CREATE TABLE courses (
    course_code VARCHAR(12) PRIMARY KEY,
    course_name VARCHAR(120) NOT NULL,
    instructor_id INT NOT NULL,
    FOREIGN KEY (instructor_id) REFERENCES instructors(instructor_id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;
CREATE TABLE enrollments (
    student_id INT NOT NULL,
    course_code VARCHAR(12) NOT NULL,
    grade VARCHAR(2) NOT NULL,
    semester VARCHAR(16) NOT NULL,
    PRIMARY KEY (student_id, course_code),
    FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (course_code) REFERENCES courses(course_code) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

INSERT INTO students VALUES (1,'An Nguyen','an@vnu.edu.vn'),(2,'Binh Tran','binh@vnu.edu.vn'),(3,'Chi Le','chi@vnu.edu.vn');
INSERT INTO instructors (instructor_name,instructor_email) VALUES
('Dr. Tuan','tuan@vnu.edu.vn'),('Dr. Lan','lan@vnu.edu.vn'),('Dr. Hung','hung@vnu.edu.vn');
INSERT INTO courses VALUES ('CS101','Intro to CS',1),('MA201','Linear Algebra',2),('PH100','Physics I',3);
INSERT INTO enrollments VALUES (1,'CS101','A','Fall2024'),(1,'MA201','B+','Fall2024'),
(2,'CS101','A-','Fall2024'),(3,'CS101','B','Fall2024'),(3,'PH100','A','Spr2025');

-- Demo C: reconstruct the five original rows.
SELECT s.student_id, s.student_name, s.student_email, c.course_code, c.course_name,
       i.instructor_name, i.instructor_email, e.grade, e.semester
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_code = c.course_code
JOIN instructors i ON c.instructor_id = i.instructor_id
ORDER BY s.student_id, c.course_code;
