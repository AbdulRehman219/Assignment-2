-- 1. Customers
CREATE TABLE customers (
    customer_id       INT PRIMARY KEY,
    email             VARCHAR(255) NOT NULL UNIQUE,
    full_name         VARCHAR(255) NOT NULL,
    address           VARCHAR(255),
    city              VARCHAR(100),
    region            VARCHAR(100),
    postal_code       VARCHAR(20),
    country           VARCHAR(100),
    phone             VARCHAR(50),
    registration_date DATE,
    channel_id        INT,
    first_order_id    INT,
    first_order_date  DATE,
    last_order_id     INT,
    last_order_date   DATE
);

-- 2. Orders
CREATE TABLE orders (
    order_id        INT PRIMARY KEY,
    customer_id     INT NOT NULL,
    order_date      DATE NOT NULL,
    total_amount    DECIMAL(10,2),
    ship_name       VARCHAR(255),
    ship_address    VARCHAR(255),
    ship_city       VARCHAR(100),
    ship_region     VARCHAR(100),
    ship_postalcode VARCHAR(20),
    ship_country    VARCHAR(100),
    shipped_date    DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- 3. Products
CREATE TABLE products (
    product_id    INT PRIMARY KEY,
    product_name  VARCHAR(255) NOT NULL,
    category_id   INT,
    unit_price    DECIMAL(10,2),
    discontinued  BIT DEFAULT 0  -- Use BIT if you're in SQL Server, BOOLEAN in Postgres, TINYINT(1) in MySQL
);

-- 4. Categories
CREATE TABLE categories (
    category_id    INT PRIMARY KEY,
    category_name  VARCHAR(255) NOT NULL,
    description    TEXT
);

-- 5. Order Items (junction between orders & products)
CREATE TABLE order_items (
    order_id    INT NOT NULL,
    product_id  INT NOT NULL,
    unit_price  DECIMAL(10,2) NOT NULL,
    quantity    INT NOT NULL,
    discount    DECIMAL(5,2) DEFAULT 0,
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- 6. Channels
CREATE TABLE channels (
    id           INT PRIMARY KEY,
    channel_name VARCHAR(255) NOT NULL
);

-- Add foreign key relationships
ALTER TABLE customers
ADD CONSTRAINT fk_channel FOREIGN KEY (channel_id) REFERENCES channels(id);

ALTER TABLE products
ADD CONSTRAINT fk_category FOREIGN KEY (category_id) REFERENCES categories(category_id);

SELECT rank,
       order_id,
       total_amount
FROM (
    SELECT 
        order_id,
        total_amount,
        DENSE_RANK() OVER (
            ORDER BY total_amount DESC, date ASC
        ) AS rank
    FROM orders
) ranked_orders
WHERE rank <= 3
ORDER BY rank;


DESCRIBE orders;

order_id        int
customer_id     int
orderdate       date
total_amount    decimal(10,2)

SELECT rank,
       order_id,
       total_amount
FROM (
    SELECT 
        order_id,
        total_amount,
        DENSE_RANK() OVER (
            ORDER BY total_amount DESC, order_date ASC
        ) AS rank
    FROM orders
) ranked_orders
WHERE rank <= 3
ORDER BY rank, order_date;

sp_help orders;   -- if you are in SQL Server

SELECT COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'orders';

SELECT rank,
       order_id,
       total_amount
FROM (
    SELECT 
        order_id,
        total_amount,
        DENSE_RANK() OVER (
            ORDER BY total_amount DESC, date ASC
        ) AS rank
    FROM orders
) ranked_orders
WHERE rank <= 3
ORDER BY rank, date;

SELECT 
    order_id,
    customer_id,
    total_amount,
    LAG(total_amount) OVER (
        PARTITION BY customer_id
        ORDER BY order_date
    ) AS previous_value,
    total_amount - LAG(total_amount) OVER (
        PARTITION BY customer_id
        ORDER BY order_date
    ) AS delta
FROM orders
ORDER BY customer_id, order_date;


SELECT 
    c.customer_id,
    c.full_name,
    o.order_id,
    o.order_date,
    o.total_amount,
    SUM(o.total_amount) OVER (
        PARTITION BY c.customer_id
        ORDER BY o.order_date
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_total
FROM customers c
JOIN orders o 
    ON c.customer_id = o.customer_id
ORDER BY c.customer_id, o.order_date;
