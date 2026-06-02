-- ============================================
-- 03 - GROUP BY, COUNT, SUM, AVG
-- ============================================

-- Total de ventas por categoría
SELECT
    cat.name       AS category,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity * oi.unit_price) AS revenue
FROM order_items oi
INNER JOIN products  p   ON oi.product_id  = p.product_id
INNER JOIN categories cat ON p.category_id  = cat.category_id
INNER JOIN orders    o   ON oi.order_id    = o.order_id
WHERE o.status != 'cancelled'
GROUP BY cat.name
ORDER BY revenue DESC;

-- Top 5 clientes por gasto total
SELECT
    c.name,
    c.country,
    COUNT(o.order_id)    AS total_orders,
    SUM(o.total_amount)  AS total_spent
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
WHERE o.status = 'delivered'
GROUP BY c.name, c.country
ORDER BY total_spent DESC
LIMIT 5;

-- Ticket promedio por método de pago
SELECT
    p.method,
    COUNT(*)          AS transactions,
    ROUND(AVG(o.total_amount), 2) AS avg_order_value
FROM payments p
INNER JOIN orders o ON p.order_id = o.order_id
WHERE p.status = 'completed'
GROUP BY p.method
ORDER BY avg_order_value DESC;