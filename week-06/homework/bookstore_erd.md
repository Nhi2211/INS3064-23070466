# Online Bookstore — Entity–relationship diagram

Hoang Thi Yen Nhi · 23070466 · INS3064 · Week 06

![Bookstore relationships](bookstore_map.svg)

Each arrow runs from a parent key to the table that holds the foreign key. One parent may have many children. A category can have zero or one parent.

## Data dictionary

PK = primary key · FK = foreign key · UQ = unique · The paired PK columns form a single composite key.

| Table | Keys | Other attributes |
|---|---|---|
| **authors** | PK `author_id` | `full_name`, `biography`, `nationality` |
| **publishers** | PK `publisher_id`, UQ `name` | `address`, `website` |
| **categories** | PK `category_id`, UQ `name`, FK `parent_id` | `description` |
| **books** | PK `book_id`, UQ `isbn`, FK `publisher_id` | `title`, `price`, `stock`, `publication_date` |
| **book_authors** | PK / FK `book_id`, PK / FK `author_id` | — |
| **book_categories** | PK / FK `book_id`, PK / FK `category_id` | — |
| **customers** | PK `customer_id`, UQ `email` | `full_name`, `password_hash`, `address`, `created_at` |
| **orders** | PK `order_id`, FK `customer_id` | `order_date`, `status`, `total_amount`, `shipping_address` |
| **order_items** | PK / FK `order_id`, PK / FK `book_id` | `quantity`, `unit_price`, `subtotal` |
| **reviews** | PK `review_id`, FK `customer_id`, FK `book_id` | `rating`, `review_text`, `review_date` |

The reviews table also enforces a unique customer and book pair. The database generates subtotal from quantity and unit_price.

## Relationships

| Parent | Child | Foreign key | Cardinality |
|---|---|---|---|
| categories | categories | `parent_id` | 1:N |
| publishers | books | `publisher_id` | 1:N |
| books | book_authors | `book_id` | 1:N |
| authors | book_authors | `author_id` | 1:N |
| books | book_categories | `book_id` | 1:N |
| categories | book_categories | `category_id` | 1:N |
| customers | orders | `customer_id` | 1:N |
| orders | order_items | `order_id` | 1:N |
| books | order_items | `book_id` | 1:N |
| customers | reviews | `customer_id` | 1:N |
| books | reviews | `book_id` | 1:N |

## Many-to-many examples

- Books and authors use book_authors. SQL by Example has two authors.
- Books and categories use book_categories. SQL by Example is in Databases and Programming.
- Orders and books use order_items. Each line records the quantity and the purchase price.
- Customers and books use reviews. Each customer may review each title once.

## Normalization

1. **1NF** — One author reference per link row prevents lists of authors in a book record.
2. **2NF** — A quantity describes one book in one order. It depends on both parts of the key.
3. **3NF** — A publisher website depends on publisher_id. Storing it in publishers avoids repeating the website for every book.

A shipping address describes the original order. It stays unchanged if the customer later moves. The generated line subtotal and the recorded checkout amount are checked by the final SQL query.
