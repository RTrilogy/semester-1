SELECT COUNT(*) FROM orders;
SELECT MAX(price) FROM menu_items;
SELECT MIN(price) FROM menu_items;
SELECT ROUND(AVG(price), 2) AS avg_price FROM orders;
SELECT COUNT(vegetarian) FROM menu_items;
SELECT SUM(delivery_fee) FROM orders;
SELECT COUNT(*) FROM orders WHERE order_time = ;

SELECT cuisine, COUNT(*) FROM restaurants GROUP BY cuisine;
SELECT restaurant_id, COUNT(*) FROM menu_items GROUP BY restaurant_id;