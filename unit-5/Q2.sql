CREATE TABLE Product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    price NUMERIC(10,2) CHECK (price >= 0),
    stock INT CHECK (stock >= 0)
);

CREATE TABLE Product_Audit (
    audit_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    product_id INT,
    operation_type VARCHAR(10),
    old_price NUMERIC(10,2),
    new_price NUMERIC(10,2),
    old_stock INT,
    new_stock INT,
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    changed_by TEXT DEFAULT CURRENT_USER
);

INSERT INTO Product VALUES
(1, 'Keyboard', 800, 20),
(2, 'Mouse', 400, 30);

CREATE OR REPLACE FUNCTION record_product_audit()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    IF TG_OP = 'UPDATE' THEN
        INSERT INTO Product_Audit (
            product_id, operation_type,
            old_price, new_price,
            old_stock, new_stock,
            changed_by
        )
        VALUES (
            OLD.product_id, 'UPDATE',
            OLD.price, NEW.price,
            OLD.stock, NEW.stock,
            CURRENT_USER
        );

        RETURN NEW;

    ELSIF TG_OP = 'DELETE' THEN
        INSERT INTO Product_Audit (
            product_id, operation_type,
            old_price, new_price,
            old_stock, new_stock,
            changed_by
        )
        VALUES (
            OLD.product_id, 'DELETE',
            OLD.price, NULL,
            OLD.stock, NULL,
            CURRENT_USER
        );

        RETURN OLD;
    END IF;

    RETURN NULL;
END;
$$;

CREATE TRIGGER product_audit_trigger
AFTER UPDATE OR DELETE ON Product
FOR EACH ROW
EXECUTE FUNCTION record_product_audit();

UPDATE Product
SET price = 850, stock = 18
WHERE product_id = 1;

DELETE FROM Product
WHERE product_id = 2;

SELECT * FROM Product_Audit
ORDER BY audit_id;

SELECT * FROM Product;