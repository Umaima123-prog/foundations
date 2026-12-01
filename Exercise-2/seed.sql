SELECT * FROM warehouses;

-- 8. Verify inventory
SELECT * FROM inventory
ORDER BY warehouse_id, product_id;