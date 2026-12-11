#1
SELECT SUM(oi.price * oi.quantity)
FROM orders o
JOIN order_items oi ON o.id = oi.order_id
WHERE o.order_date >= DATE_TRUNC('month', CURRENT_DATE) AND o.order_date < DATE_TRUNC('month', CURRENT_DATE) + INTERVAL '1 month' AND o.payment_status = 'Оплачен' AND o.status != 'Отменен';


#2
SELECT o.id, o.order_date, u.name, SUM(oi.price * oi.quantity)
FROM orders o
JOIN users u ON o.client_id = u.id
JOIN order_items oi ON o.id = oi.order_id
GROUP BY o.id, o.order_date, u.name
ORDER BY sum DESC
LIMIT 1;


#3
SELECT c.name, COUNT(p.id)
FROM categories c
JOIN products p ON c.id = p.category_id
GROUP BY c.id, c.name;


#4
SELECT TO_CHAR(delivery_date, 'YYYY-MM'), COUNT(DISTINCT order_id)
FROM delivery_status
WHERE delivery_status = 'Доставлен'
GROUP BY DATE_TRUNC('month', delivery_date), TO_CHAR(delivery_date, 'YYYY-MM')
ORDER BY count DESC
LIMIT 1;


#5
SELECT AVG(sum)
FROM(
    SELECT o.id, SUM(oi.price * oi.quantity)
    FROM orders o
    JOIN order_items oi ON o.id = oi.order_id
    WHERE o.status = 'Отменен'
    GROUP BY o.id
);
