
--ขั้นตอนที่2 schema.sql

CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    price NUMERIC(10,2) NOT NULL, CHECK(price >= 0),
    stock INTEGER NOT NULL DEFAULT 0 CHECK (stock >= 0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    category_id INTEGER NOT NULL REFERENCES categories(id)
);

CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE

);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(id),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP

);

CREATE TABLE order_items (
    order_id INTEGER NOT NULL REFERENCES orders(id),
    product_id INTEGER NOT NULL REFERENCES products(id),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0),
    PRIMARY KEY(order_id, product_id)

);

--ขั้นตอนที่ 3


--INSERT

INSERT INTO categories (name) VALUES ('Keyboard'), ('Mouse'), ('Monitor');

INSERT INTO products (name, price, stock, category_id) VALUES
    ('PSU Keyboard M1', 1800.00, 15, 1),
    ('PSU Wireless Keyboard W1', 2000.00, 5, 1),
    ('PSU Mouse M1', 350.00, 15, 2),
    ('PSU Wireless Mouse W2', 500.00, 5, 2),
    ('24" Monitor M1', 4550.00, 15, 3),
    ('27" Monitor W2', 8000.00, 5, 3);

INSERT INTO customers (name, email) VALUES
    ('เฟรม', 'frame@example.com'),
    ('เปรม', 'prem@example.com'),
    ('การ์ตูน', 'cartoon@example.com');

INSERT INTO orders (customer_id) VALUES (1), (2);

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
    (1, 1, 1, 1800.00),
    (1, 4, 2, 500.00),
    (2, 5, 1, 4550.00),
    (2, 3, 1, 350.00),
    (2, 2, 3, 2000.00);



--UPDATE

UPDATE products SET price = 2500.00 WHERE id = 2;
SELECT id, name. price FROM products WHERE id =2;


--DELETE

DELETE FROM categories WHERE id = 1;


--Query 4.1
SELECT p.name AS product, p.price, c.name AS category
FROM products p
INNER JOIN categories c ON c.id = p.category_id
ORDER BY p.price DESC;


--Query 4.2
SELECT o.id AS order_id, cu.name AS customer, SUM(oi.quantity * oi.unit_price) AS total
FROM orders o
JOIN customers cu ON cu.id = o.customer_id
JOIN order_items oi ON oi.order_id = o.id
GROUP BY o.id, cu.name
ORDER BY o.id;


--Query 4.3
INSERT INTO categories (name) VALUES ('Headset');

SELECT c.name AS category, COUNT(p.id) AS product_count
FROM categories c
LEFT JOIN products p ON p.category_id = c.id
GROUP BY c.id, c.name
ORDER BY c.id;