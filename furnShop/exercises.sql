#1
SELECT SUM(oi.price * oi.quantity)
FROM orders o
JOIN order_items oi ON o.id = oi.order_id
WHERE o.order_date >= DATE_TRUNC('month', CURRENT_DATE) AND o.order_date < DATE_TRUNC('month', CURRENT_DATE) + INTERVAL '1 month' AND o.payment_status = 'Оплачен' AND o.status != 'Отменен';


#2
SELECT o.id AS order_id, o.order_date, u.name AS client, SUM(oi.price * oi.quantity) AS total_price
FROM orders o
JOIN users u ON o.client_id = u.id
JOIN order_items oi ON o.id = oi.order_id
GROUP BY o.id, o.order_date, u.name
ORDER BY total_price DESC
LIMIT 1;


#3
SELECT c.name AS category, COUNT(p.id)
FROM categories c
LEFT JOIN products p ON c.id = p.category_id
GROUP BY c.id, c.name;


#4
SELECT TO_CHAR(delivery_date, 'YYYY-MM') AS month, COUNT(DISTINCT order_id) AS delivery_count
FROM delivery_status
WHERE delivery_status = 'Доставлен'
GROUP BY DATE_TRUNC('month', delivery_date), TO_CHAR(delivery_date, 'YYYY-MM')
ORDER BY delivery_count DESC
LIMIT 1;


#5
SELECT ROUND(AVG(order_total), 2)
FROM (
    SELECT o.id, SUM(oi.price * oi.quantity) AS order_total
    FROM orders o
    JOIN order_items oi ON o.id = oi.order_id
    WHERE o.status = 'Отменен'
    GROUP BY o.id
);