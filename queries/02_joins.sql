-- ============================================
-- 02 - JOINs (INNER, LEFT)
-- ============================================

-- Órdenes con nombre del cliente
SELECT
    o.order_id,
    c.name   AS customer_name,
    o.order_date,
    o.status,
    o.total_amount
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
ORDER BY o.order_date;

-- Detalle completo: qué compró cada cliente
SELECT
    c.name         AS customer,
    p.name         AS product,
    oi.quantity,
    oi.unit_price,
    (oi.quantity * oi.unit_price) AS subtotal
FROM order_items oi
INNER JOIN orders   o ON oi.order_id   = o.order_id
INNER JOIN customers c ON o.customer_id = c.customer_id
INNER JOIN products  p ON oi.product_id = p.product_id
ORDER BY c.name;

-- Clientes que NUNCA han comprado (LEFT JOIN)
SELECT c.name, c.email
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;