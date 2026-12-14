BEGIN ISOLATION LEVEL READ COMMITTED;

UPDATE products SET quantity = quantity - 10 WHERE product_id = 2;

COMMIT;