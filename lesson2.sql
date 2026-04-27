CREATE TABLE lesson2.inventory (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100),
    quantity INT
);

INSERT INTO lesson2.inventory (product_name, quantity)
VALUES
('Laptop', 10),
('Mouse', 2),
('Keyboard', 5);

CREATE OR REPLACE PROCEDURE lesson2.check_stock(
    IN p_id INT,
    IN p_qty INT
)
LANGUAGE plpgsql
AS $$
DECLARE
    current_qty INT;
BEGIN
    SELECT quantity
    INTO current_qty
    FROM lesson2.inventory
    WHERE product_id = p_id;

    IF current_qty < p_qty THEN
        RAISE EXCEPTION 'Không đủ hàng trong kho';
    ELSE
        RAISE NOTICE 'Đủ hàng trong kho';
    END IF;
END;
$$;

CALL lesson2.check_stock(1, 3);

CALL lesson2.check_stock(2, 5);