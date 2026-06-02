-- ============================================
-- 01 - SELECT básico, WHERE, ORDER BY
-- ============================================

-- Todos los productos con su precio
SELECT name, price, stock
FROM products
ORDER BY price DESC;

-- Productos con stock bajo (menos de 50 unidades)
SELECT name, stock
FROM products
WHERE stock < 50
ORDER BY stock ASC;

-- Clientes de Colombia
SELECT name, email
FROM customers
WHERE country = 'Colombia'
ORDER BY name;

-- Órdenes entregadas en 2024
SELECT order_id, order_date, total_amount
FROM orders
WHERE status = 'delivered'
  AND order_date >= '2024-01-01'
ORDER BY order_date;