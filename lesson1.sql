CREATE TABLE lesson1.order_detail (
    id SERIAL PRIMARY KEY,
    order_id INT,
    product_name VARCHAR(100),
    quantity INT,
    unit_price NUMERIC
);

INSERT INTO lesson1.order_detail (order_id, product_name, quantity, unit_price)
VALUES
(1, 'Laptop', 2, 15000000),
(1, 'Mouse', 3, 200000),
(2, 'Keyboard', 1, 500000);

CREATE OR REPLACE PROCEDURE lesson1.calculate_order_total(
    IN order_id_input INT,
    OUT total NUMERIC
)
LANGUAGE plpgsql
AS $$
BEGIN
    SELECT SUM(quantity * unit_price)
    INTO total
    FROM lesson1.order_detail
    WHERE order_id = order_id_input;
END;
$$;

CALL lesson1.calculate_order_total(1, NULL);