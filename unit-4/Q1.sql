CREATE TABLE Order_Details (
    order_id INT,
    order_date DATE,
    customer_id INT,
    customer_name VARCHAR(100),
    customer_city VARCHAR(100),
    product_id INT,
    product_name VARCHAR(100),
    unit_price NUMERIC(10,2),
    quantity INT
);

INSERT INTO Order_Details VALUES
(1, '2026-12-01', 101, 'Aman', 'Bhilai',
 201, 'Keyboard', 800, 2),
(1, '2026-12-01', 101, 'Aman', 'Bhilai',
 202, 'Mouse', 400, 1),
(2, '2026-12-02', 102, 'Riya', 'Raipur',
 201, 'Keyboard', 800, 1);

CREATE TABLE Customer (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    customer_city VARCHAR(100)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    order_date DATE NOT NULL,
    customer_id INT REFERENCES Customer(customer_id)
);

CREATE TABLE Product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    unit_price NUMERIC(10,2) CHECK (unit_price >= 0)
);

CREATE TABLE Order_Item (
    order_id INT REFERENCES Orders(order_id),
    product_id INT REFERENCES Product(product_id),
    quantity INT CHECK (quantity > 0),
    PRIMARY KEY (order_id, product_id)
);

INSERT INTO Customer VALUES
(101, 'Aman', 'Bhilai'),
(102, 'Riya', 'Raipur');

INSERT INTO Orders VALUES
(1, '2026-12-01', 101),
(2, '2026-12-02', 102);

INSERT INTO Product VALUES
(201, 'Keyboard', 800),
(202, 'Mouse', 400);

INSERT INTO Order_Item VALUES
(1, 201, 2),
(1, 202, 1),
(2, 201, 1);

SELECT o.order_id, o.order_date,
       c.customer_name, p.product_name,
       p.unit_price, oi.quantity,
       p.unit_price * oi.quantity AS item_total
FROM Orders o
JOIN Customer c ON o.customer_id = c.customer_id
JOIN Order_Item oi ON o.order_id = oi.order_id
JOIN Product p ON oi.product_id = p.product_id;