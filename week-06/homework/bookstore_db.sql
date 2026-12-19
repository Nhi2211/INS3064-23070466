-- INS3064 | Homework 06 | Online Bookstore | 2026-12-19
-- Hoang Thi Yen Nhi | Student ID 23070466
-- Import once into a clean lab instance. No existing database is dropped.
/*
  1NF: Each value is atomic. Multiple authors and genres use separate link rows.
  2NF: Link tables have composite keys and no partial dependencies.
       Order quantity and the agreed price belong to the whole order/book pair.
  3NF: Publisher details occur only in publishers. A book stores publisher_id.
       Shipping address and unit price record facts at checkout and can differ
       from current customer or catalog data. The line subtotal is generated,
       never entered independently. The header total is the amount agreed at
       checkout. A final query checks every amount against its line items.
*/
SET NAMES utf8mb4;
CREATE DATABASE bookstore_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE bookstore_db;

CREATE TABLE authors (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(120) NOT NULL,
    biography TEXT,
    nationality VARCHAR(60) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE publishers (
    publisher_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(120) NOT NULL UNIQUE,
    address VARCHAR(240) NOT NULL,
    website VARCHAR(240)
) ENGINE=InnoDB;

CREATE TABLE categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(80) NOT NULL UNIQUE,
    description TEXT,
    parent_id INT DEFAULT NULL,
    FOREIGN KEY (parent_id) REFERENCES categories(category_id) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(180) NOT NULL,
    isbn CHAR(13) NOT NULL UNIQUE,
    publisher_id INT NOT NULL,
    price DECIMAL(12,2) NOT NULL CHECK (price > 0),
    stock INT NOT NULL DEFAULT 0 CHECK (stock >= 0),
    publication_date DATE NOT NULL,
    FOREIGN KEY (publisher_id) REFERENCES publishers(publisher_id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE book_authors (
    book_id INT NOT NULL,
    author_id INT NOT NULL,
    PRIMARY KEY (book_id, author_id),
    FOREIGN KEY (book_id) REFERENCES books(book_id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (author_id) REFERENCES authors(author_id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE book_categories (
    book_id INT NOT NULL,
    category_id INT NOT NULL,
    PRIMARY KEY (book_id, category_id),
    FOREIGN KEY (book_id) REFERENCES books(book_id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (category_id) REFERENCES categories(category_id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(120) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    address VARCHAR(240) NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status ENUM('pending','processing','shipped','delivered','cancelled') NOT NULL DEFAULT 'pending',
    total_amount DECIMAL(12,2) NOT NULL CHECK (total_amount >= 0),
    shipping_address VARCHAR(240) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE order_items (
    order_id INT NOT NULL,
    book_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price DECIMAL(12,2) NOT NULL CHECK (unit_price > 0),
    subtotal DECIMAL(14,2) GENERATED ALWAYS AS (quantity * unit_price) STORED,
    PRIMARY KEY (order_id, book_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (book_id) REFERENCES books(book_id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE reviews (
    review_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    book_id INT NOT NULL,
    rating TINYINT NOT NULL CHECK (rating BETWEEN 1 AND 5),
    review_text TEXT NOT NULL,
    review_date DATE NOT NULL,
    UNIQUE (customer_id, book_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (book_id) REFERENCES books(book_id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Fictional catalog, prices in VND.
INSERT INTO authors (full_name,biography,nationality) VALUES
('Le Mai Ha','Teaches visual communication in Hanoi.','Vietnamese'),
('Nguyen Anh Son','Writes practical guides to relational data.','Vietnamese'),
('Aiko Mori','Illustrates urban field guides.','Japanese'),
('Bui Van Khoi','Researches small retail businesses.','Vietnamese'),
('Tran Thu Ly','Documents regional cooking traditions.','Vietnamese'),
('Mina Patel','Designs introductory coding courses.','Indian');

INSERT INTO publishers (name,address,website) VALUES
('Lake House Press','Hanoi, Vietnam','https://lake.example.org'),
('North Star Books','Da Nang, Vietnam','https://north.example.org'),
('River Ink','Can Tho, Vietnam','https://river.example.org'),
('Paper Grid','Hue, Vietnam','https://grid.example.org');

INSERT INTO categories (name,description) VALUES
('Technology','Computing and software'),('Design','Visual communication'),
('Business','Retail operations'),('Culture','Local traditions');
INSERT INTO categories (name,description,parent_id) VALUES
('Databases','Data modeling and SQL',1),('Programming','Software development',1);

INSERT INTO books (title,isbn,publisher_id,price,stock,publication_date) VALUES
('SQL by Example','9780000000118',1,160000,23,'2024-05-10'),
('Charts That Explain','9780000000125',2,185000,17,'2024-07-08'),
('Street Sketches','9780000000132',4,210000,9,'2023-05-11'),
('Small Shop Finance','9780000000149',3,145000,12,'2025-01-09'),
('A Kitchen in Hue','9780000000156',3,230000,15,'2024-04-14'),
('First Steps in PHP','9780000000163',1,175000,25,'2025-03-03'),
('Retail Data Lab','9780000000170',2,250000,8,'2025-07-01'),
('Postcards from Hanoi','9780000000187',4,120000,0,'2025-11-18');

INSERT INTO book_authors VALUES
(1,2),(1,6),(2,1),(3,3),(4,4),(5,5),(6,6),(7,2),(7,4),(8,1),(8,3);
INSERT INTO book_categories VALUES
(1,5),(1,6),(2,2),(2,3),(3,2),(3,4),(4,3),(5,4),(6,6),(7,3),(7,5),(8,4);

-- Demo hashes use randomly generated, discarded secrets. No user credentials.
INSERT INTO customers (full_name,email,password_hash,address,created_at) VALUES
('Pham Khanh An', 'reader1@example.org', 'scrypt$16384$8$1$7ade6ed54a35c183be83b239ff8a250e$c6244caebdfeaaa714e700dbd6c64e9f48821006b5cb9cd02070f553b3384e60', '12 Lotus Lane, Hanoi', '2025-12-03 09:00:00'),
('Vu Bao Linh', 'reader2@example.org', 'scrypt$16384$8$1$73f25c1d04e0999bdd7132da801e7dbf$099a39aa83d8a3452f4b7abe32f8a287720b1f6b711b309158cbdda0ef5c1342', '13 Lotus Lane, Hai Phong', '2025-12-03 09:00:00'),
('Hoang Gia Minh', 'reader3@example.org', 'scrypt$16384$8$1$af385ad3ee11837efea92ada46d5fc8f$322b17fd4facc1b53fe99799fe6f533ea574cd5b1735064488af146ae9c3ab64', '14 Lotus Lane, Da Nang', '2025-12-03 09:00:00'),
('Do Nhat Nam', 'reader4@example.org', 'scrypt$16384$8$1$c6ca6b5624e7e4020300bfd0df439666$36294418f4f823e920f6d81a652075bd5c5450170fcc12083a5581eddd9c46fc', '15 Lotus Lane, Hue', '2025-12-03 09:00:00'),
('Le Ha My', 'reader5@example.org', 'scrypt$16384$8$1$8ab94a8d93f45e052d25c22429873833$ee9881bec9e1d8782d9dff5318756c25f06d7b3436b71c32b976b9023e3ae9ac', '16 Lotus Lane, Can Tho', '2025-12-03 09:00:00'),
('Dang Thanh Lam', 'reader6@example.org', 'scrypt$16384$8$1$2533ac24d8bc8e07b8516dabc1a7e52d$af45f43fd3dde1b62f67e0d91a44a83689b36bdfd87802f25033ecf4c3230000', '17 Lotus Lane, Hanoi', '2025-12-03 09:00:00');

INSERT INTO orders (customer_id,order_date,status,total_amount,shipping_address) VALUES
(1, '2026-01-02 10:30:00', 'delivered', 485000, '12 Lotus Lane, Hanoi'),
(2, '2026-02-03 10:30:00', 'delivered', 500000, '13 Lotus Lane, Hai Phong'),
(3, '2026-02-04 10:30:00', 'delivered', 390000, '14 Lotus Lane, Da Nang'),
(1, '2026-04-05 10:30:00', 'delivered', 425000, '12 Lotus Lane, Hanoi'),
(4, '2026-06-06 10:30:00', 'delivered', 395000, '15 Lotus Lane, Hue'),
(5, '2026-08-07 10:30:00', 'delivered', 415000, '16 Lotus Lane, Can Tho'),
(2, '2026-10-08 10:30:00', 'delivered', 510000, '13 Lotus Lane, Hai Phong');

INSERT INTO order_items (order_id,book_id,quantity,unit_price) VALUES
(1, 1, 2, 150000),
(1, 2, 1, 185000),
(2, 3, 1, 210000),
(2, 4, 2, 145000),
(3, 5, 1, 230000),
(3, 1, 1, 160000),
(4, 6, 1, 175000),
(4, 7, 1, 250000),
(5, 4, 1, 145000),
(5, 7, 1, 250000),
(6, 2, 1, 185000),
(6, 5, 1, 230000),
(7, 6, 2, 175000),
(7, 1, 1, 160000);

INSERT INTO reviews (customer_id,book_id,rating,review_text,review_date) VALUES
(1, 1, 5, 'The join examples helped me understand foreign keys.', '2026-11-01'),
(1, 2, 4, 'Useful color examples.', '2026-11-02'),
(1, 6, 4, 'Clear introduction to forms.', '2026-11-03'),
(1, 7, 5, 'The inventory project was easy to follow.', '2026-11-04'),
(2, 3, 4, 'Loved the pencil sketches.', '2026-11-05'),
(2, 4, 3, 'Useful cases but few exercises.', '2026-11-06'),
(2, 6, 5, 'The examples worked on my laptop.', '2026-11-07'),
(3, 5, 5, 'Clear instructions for each recipe.', '2026-11-08'),
(4, 4, 2, 'I needed more detail on returns.', '2026-11-09'),
(5, 2, 4, 'The chart labels are easy to read.', '2026-11-10');

-- Verify the catalog and line totals. The second query should return zero rows.
SHOW TABLES;
SELECT o.order_id, o.total_amount, SUM(i.subtotal) AS calculated_total
FROM orders o LEFT JOIN order_items i ON o.order_id = i.order_id
GROUP BY o.order_id, o.total_amount
HAVING COUNT(i.book_id) = 0 OR o.total_amount <> SUM(i.subtotal);
