SET lock_timeout = '30s';

BEGIN;

UPDATE inventory
SET on_hand = on_hand + 1
WHERE warehouse_id = 10 AND product_id = 7
RETURNING *;

COMMIT;