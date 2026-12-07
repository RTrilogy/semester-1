SELECT r.restaurant_id, m.name
FROM menu_items m
LEFT JOIN order_items o 
ON m.item_id = o.item_id
JOIN restaurants r
ON r.restaurant_id = m.restaurant_id
WHERE o.order_id IS NULL;

SELECT name
FROM menu_items
WHERE item_id IN (
    SELECT item_id
    FROM order_items
    WHERE order_id IS NULL
);