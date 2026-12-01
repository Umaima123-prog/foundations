BEGIN;

SELECT *
FROM inventory
WHERE warehouse_id = 10 AND product_id = 7
FOR UPDATE;

COMMIT;