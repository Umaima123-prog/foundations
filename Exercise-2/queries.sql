-- Query 1: Inventory JOIN

SELECT
    w.name AS warehouse,
    p.sku,
    i.on_hand,
    i.reserved,
    (i.on_hand - i.reserved) AS available
FROM inventory i
JOIN warehouses w ON i.warehouse_id = w.id
JOIN products p ON i.product_id = p.id
ORDER BY w.name, p.sku;


-- Query 2: Products Without Inventory

SELECT
    p.id,
    p.sku,
    p.name
FROM products p
LEFT JOIN inventory i ON p.id = i.product_id
WHERE i.product_id IS NULL
ORDER BY p.id;