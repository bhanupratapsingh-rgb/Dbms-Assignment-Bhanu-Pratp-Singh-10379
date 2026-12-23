CREATE TABLE Product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    price NUMERIC(10, 2) NOT NULL CHECK (price >= 0),
    stock INT NOT NULL CHECK (stock >= 0)
);

CREATE TABLE Product_Audit (
    audit_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    product_id INT NOT NULL,
    operation VARCHAR(10) NOT NULL,
    old_price NUMERIC(10, 2),
    new_price NUMERIC(10, 2),
    old_stock INT,
    new_stock INT,
    changed_by VARCHAR(100) DEFAULT CURRENT_USER,
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE OR REPLACE FUNCTION log_product_audit()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    IF TG_OP = 'UPDATE' THEN
        INSERT INTO Product_Audit (
            product_id, operation, old_price, new_price, old_stock, new_stock
        )
        VALUES (
            OLD.product_id, 'UPDATE', OLD.price, NEW.price, OLD.stock, NEW.stock
        );
        RETURN NEW;
    ELSIF TG_OP = 'DELETE' THEN
        INSERT INTO Product_Audit (
            product_id, operation, old_price, new_price, old_stock, new_stock
        )
        VALUES (
            OLD.product_id, 'DELETE', OLD.price, NULL, OLD.stock, NULL
        );
        RETURN OLD;
    END IF;
    RETURN NULL;
END;
$$;

CREATE TRIGGER trg_product_audit
AFTER UPDATE OR DELETE ON Product
FOR EACH ROW
EXECUTE FUNCTION log_product_audit();

INSERT INTO Product (product_id, product_name, price, stock) VALUES
(1, 'Laptop', 55000.00, 10),
(2, 'Mouse', 500.00, 50);

UPDATE Product
SET price = 54000.00, stock = 8
WHERE product_id = 1;

DELETE FROM Product
WHERE product_id = 2;

SELECT * FROM Product ORDER BY product_id;
SELECT * FROM Product_Audit ORDER BY audit_id;