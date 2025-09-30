SELECT c.*
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.customer_id IS NULL


SELECT p.product_name
FROM orders_items oi
RIGHT JOIN products p
    ON oi.product_id = p.product_id
WHERE oi.product_id IS NULL


SELECT p.product_name
FROM products p 
LEFT JOIN stocks s 
    ON p.product_id = s.product_id
WHERE s.product_id IS NULL


SELECT 
    p.brand_name,
    s.store_name, 
    SUM(oi.quantity) AS total_vendido
FROM orders o 
JOIN stores s 
    ON o.store_id = s.store_id
JOIN order_items oi 
    ON o.order_id = oi.order_id
JOIN products p 
    ON oi.product_id = p.product_id
JOIN brands b 
    ON p.brand_id = b.brand_id
GROUP BY p.brand_name, s.store_name
ORDER BY p.brand_name, s.store_name

SELECT s.*
FROM staffs s 
LEFT JOIN orders o 
    ON s.staff_id = o.staff_id
WHERE o.order_id IS NULL