CREATE TABLE Customer (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL
);

CREATE TABLE Product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price NUMERIC(10, 2) NOT NULL CHECK (price >= 0)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES Customer(customer_id) ON DELETE RESTRICT,
    order_date DATE NOT NULL
);

CREATE TABLE Order_Item (
    order_id INT NOT NULL REFERENCES Orders(order_id) ON DELETE CASCADE,
    product_id INT NOT NULL REFERENCES Product(product_id) ON DELETE RESTRICT,
    quantity INT NOT NULL CHECK (quantity > 0),
    PRIMARY KEY (order_id, product_id)
);

INSERT INTO Customer (customer_id, customer_name) VALUES
(1, 'Aman'),
(2, 'Riya'),
(3, 'Karan');

INSERT INTO Product (product_id, product_name, category, price) VALUES
(101, 'Keyboard', 'Electronics', 800.00),
(102, 'Mouse', 'Electronics', 400.00),
(103, 'Notebook', 'Stationery', 100.00),
(104, 'Pen', 'Stationery', 20.00);

INSERT INTO Orders (order_id, customer_id, order_date) VALUES
(1, 1, '2026-11-05'),
(2, 2, '2026-11-15'),
(3, 1, '2026-12-02');

INSERT INTO Order_Item (order_id, product_id, quantity) VALUES
(1, 101, 1),
(1, 102, 2),
(2, 103, 5),
(3, 101, 2);

SELECT c.customer_id,
       c.customer_name,
       COALESCE(SUM(oi.quantity * p.price), 0) AS total_spent
FROM Customer c
LEFT JOIN Orders o ON c.customer_id = o.customer_id
LEFT JOIN Order_Item oi ON o.order_id = oi.order_id
LEFT JOIN Product p ON oi.product_id = p.product_id
GROUP BY c.customer_id, c.customer_name
ORDER BY c.customer_id;

SELECT p.product_id,
       p.product_name
FROM Product p
LEFT JOIN Order_Item oi ON p.product_id = oi.product_id
WHERE oi.product_id IS NULL
ORDER BY p.product_id;

SELECT o.order_id,
       SUM(oi.quantity * p.price) AS order_total
FROM Orders o
JOIN Order_Item oi ON o.order_id = oi.order_id
JOIN Product p ON oi.product_id = p.product_id
GROUP BY o.order_id
ORDER BY order_total DESC, o.order_id ASC
LIMIT 1;

SELECT DATE_TRUNC('month', o.order_date)::DATE AS month,
       SUM(oi.quantity * p.price) AS revenue
FROM Orders o
JOIN Order_Item oi ON o.order_id = oi.order_id
JOIN Product p ON oi.product_id = p.product_id
GROUP BY DATE_TRUNC('month', o.order_date)
ORDER BY month;

SELECT p.category,
       COALESCE(SUM(oi.quantity * p.price), 0) AS sales
FROM Product p
LEFT JOIN Order_Item oi ON p.product_id = oi.product_id
GROUP BY p.category
ORDER BY p.category;

WITH customer_totals AS (
    SELECT c.customer_id,
           c.customer_name,
           COALESCE(SUM(oi.quantity * p.price), 0) AS total_spent
    FROM Customer c
    LEFT JOIN Orders o ON c.customer_id = o.customer_id
    LEFT JOIN Order_Item oi ON o.order_id = oi.order_id
    LEFT JOIN Product p ON oi.product_id = p.product_id
    GROUP BY c.customer_id, c.customer_name
)
SELECT customer_id,
       customer_name,
       total_spent
FROM customer_totals
WHERE total_spent > (SELECT AVG(total_spent) FROM customer_totals)
ORDER BY total_spent DESC, customer_id ASC;