-- Create tables
CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT,
    city TEXT
);

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    product_name TEXT NOT NULL,
    price REAL NOT NULL
);

CREATE TABLE sales (
    sale_id INTEGER PRIMARY KEY,
    customer_id INTEGER,
    product_id INTEGER,
    quantity INTEGER,
    sale_date TEXT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Insert data
INSERT INTO customers (name, email, city) VALUES
('John Smith', 'john@email.com', 'Durban'),
('Aisha Khan', 'aisha@email.com', 'Cape Town'),
('Thabo Ndlovu', 'thabo@email.com', 'Johannesburg');

INSERT INTO products (product_name, price) VALUES
('Laptop', 12000),
('Smartphone', 8000),
('Printer', 3500);

INSERT INTO sales (customer_id, product_id, quantity, sale_date) VALUES
(1, 1, 1, '2025-01-10'),
(2, 2, 2, '2025-01-11'),
(3, 3, 1, '2025-01-12');

-- Business queries
SELECT SUM(p.price * s.quantity) AS total_revenue
FROM sales s
JOIN products p ON s.product_id = p.product_id;

SELECT p.product_name, SUM(s.quantity) AS total_sold
FROM sales s
JOIN products p ON s.product_id = p.product_id
GROUP BY p.product_name;

SELECT c.name, SUM(p.price * s.quantity) AS customer_spend
FROM sales s
JOIN customers c ON s.customer_id = c.customer_id
JOIN products p ON s.product_id = p.product_id
GROUP BY c.name;
