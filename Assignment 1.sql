CREATE TABLE color (
    id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    extra_fee DECIMAL(10,2) DEFAULT 0
);



-- 2. Customer table
CREATE TABLE customer (
    id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    favorite_color_id INT,
    FOREIGN KEY (favorite_color_id) REFERENCES color(id)
);


-- 3. Category table
CREATE TABLE category (
    id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    parent_id INT,
    FOREIGN KEY (parent_id) REFERENCES category(id)
);


-- 4. Clothing table
CREATE TABLE clothing (
    id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    size VARCHAR(10) CHECK (size IN ('S','M','L','XL','2XL','3XL')),
    price DECIMAL(10,2) NOT NULL,
    color_id INT,
    category_id INT,
    FOREIGN KEY (color_id) REFERENCES color(id),
    FOREIGN KEY (category_id) REFERENCES category(id)
);


-- 5. Clothing Order table
CREATE TABLE clothing_order (
    id INT PRIMARY KEY,
    customer_id INT,
    clothing_id INT,
    items INT NOT NULL CHECK (items > 0),
    order_date DATE NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customer(id),
    FOREIGN KEY (clothing_id) REFERENCES clothing(id)
);


-- 1. Insert into color
INSERT INTO color (id, name, extra_fee) VALUES
(1, 'Red', 2.00),
(2, 'Blue', 0.00),
(3, 'Green', 1.50),
(4, 'Black', 0.00),
(5, 'White', 0.00);

-- 2. Insert into customer
INSERT INTO customer (id, first_name, last_name, favorite_color_id) VALUES
(1, 'Alice', 'Smith', 2),   -- favorite Blue
(2, 'Bob', 'Johnson', 1),   -- favorite Red
(3, 'Charlie', 'Brown', 4), -- favorite Black
(4, 'Diana', 'Miller', 3),  -- favorite Green
(5, 'Ethan', 'Davis', 5);   -- favorite White

-- 3. Insert into category
INSERT INTO category (id, name, parent_id) VALUES
(1, 'Clothing', NULL),
(2, 'Shirts', 1),
(3, 'Pants', 1),
(4, 'Shoes', 1),
(5, 'Jackets', 1);

-- 4. Insert into clothing
INSERT INTO clothing (id, name, size, price, color_id, category_id) VALUES
(1, 'T-Shirt', 'M', 20.00, 2, 2),   -- Blue shirt
(2, 'Jeans', 'L', 40.00, 4, 3),     -- Black jeans
(3, 'Sneakers', 'XL', 60.00, 1, 4), -- Red sneakers
(4, 'Hoodie', 'L', 35.00, 3, 5),    -- Green hoodie
(5, 'Cap', 'M', 15.00, 5, 2);       -- White cap

-- 5. Insert into clothing_order
INSERT INTO clothing_order (id, customer_id, clothing_id, items, order_date) VALUES
(1, 1, 1, 2, '2025-09-01'), -- Alice buys Blue T-Shirt
(2, 2, 3, 1, '2025-09-02'), -- Bob buys Red Sneakers
(3, 3, 2, 1, '2025-09-03'), -- Charlie buys Black Jeans
(4, 4, 4, 2, '2025-09-04'), -- Diana buys Green Hoodie
(5, 5, 5, 1, '2025-09-05'); -- Ethan buys White Cap


SELECT 
    cl.name AS clothes,
    co.name AS color,
    cu.last_name,
    cu.first_name
FROM clothing_order o
JOIN clothing cl 
    ON o.clothing_id = cl.id
JOIN color co 
    ON cl.color_id = co.id
JOIN customer cu 
    ON o.customer_id = cu.id
WHERE cl.color_id = cu.favorite_color_id
ORDER BY co.name ASC;


SELECT 
    cu.last_name,
    cu.first_name,
    co.name AS favorite_color
FROM customer cu
JOIN color co 
    ON cu.favorite_color_id = co.id
LEFT JOIN clothing_order o 
    ON cu.id = o.customer_id
WHERE o.id IS NULL;


INSERT INTO customer (id, first_name, last_name, favorite_color_id)
VALUES (6, 'Fiona', 'Wilson', 1);  -- Favorite Red, no purchases


SELECT 
    cu.last_name,
    cu.first_name,
    co.name AS favorite_color
FROM customer cu
JOIN color co 
    ON cu.favorite_color_id = co.id
LEFT JOIN clothing_order o 
    ON cu.id = o.customer_id
WHERE o.id IS NULL;



SELECT 
    main.name AS category,
    sub.name AS subcategory
FROM category main
LEFT JOIN category sub 
    ON sub.parent_id = main.id
WHERE main.parent_id IS NULL;
