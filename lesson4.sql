CREATE TABLE lesson4.products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    price NUMERIC,
    discount_percent INT
);

INSERT INTO lesson4.products (name, price, discount_percent)
VALUES
('Laptop', 20000000, 10),
('Phone', 15000000, 60),
('Mouse', 500000, 20);

CREATE OR REPLACE PROCEDURE lesson4.calculate_discount(
    IN p_id INT,
    OUT p_final_price NUMERIC
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_price NUMERIC;
    v_discount INT;
BEGIN
    SELECT price, discount_percent
    INTO v_price, v_discount
    FROM lesson4.products
    WHERE id = p_id;

    v_discount := CASE
        WHEN v_discount > 50 THEN 50
        ELSE v_discount
    END;

    p_final_price := v_price - (v_price * v_discount / 100);

    UPDATE lesson4.products
    SET price = p_final_price
    WHERE id = p_id;
END;
$$;

CALL lesson4.calculate_discount(2, NULL);

SELECT price
FROM lesson4.products
WHERE id = 2;