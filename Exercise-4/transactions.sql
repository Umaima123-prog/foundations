BEGIN;

UPDATE inventory
SET on_hand = on_hand + 5
WHERE id = FIRST_ROW_ID;

UPDATE inventory
SET on_hand = on_hand + 10
WHERE id = SECOND_ROW_ID;

ROLLBACK;
SELECT * FROM inventory
WHERE id IN (FIRST_ROW_ID, SECOND_ROW_ID);

-- Rollback




BEGIN;

UPDATE inventory
SET on_hand = on_hand + 5
WHERE warehouse_id = 10 AND product_id = 7
RETURNING *;

UPDATE inventory
SET on_hand = on_hand + 10
WHERE warehouse_id = 11 AND product_id = 1
RETURNING *;
SELECT * FROM inventory
WHERE (warehouse_id = 10 AND product_id = 7)
   OR (warehouse_id = 11 AND product_id = 1);

ROLLBACK;

SELECT * FROM inventory
WHERE (warehouse_id = 10 AND product_id = 7)
   OR (warehouse_id = 11 AND product_id = 1);
