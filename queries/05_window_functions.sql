-- ============================================
-- 05 - Window Functions (nivel avanzado)
-- ============================================

-- Ranking de productos más vendidos
SELECT
    p.name,
    SUM(oi.quantity) AS units_sold,
    RANK() OVER (ORDER BY SUM(oi.quantity) DESC) AS sales_rank
FROM order_items oi
INNER JOIN products p ON oi.product_id = p.product_id
GROUP BY p.name
ORDER BY sales_rank;

-- Comparar cada venta con el promedio de su categoría
SELECT
    p.name                AS product,
    cat.name              AS category,
    p.price,
    ROUND(AVG(p.price) OVER (PARTITION BY cat.category_id), 2) AS avg_category_price,
    ROUND(p.price - AVG(p.price) OVER (PARTITION BY cat.category_id), 2) AS diff_from_avg
FROM products p
INNER JOIN categories cat ON p.category_id = cat.category_id
ORDER BY category, diff_from_avg DESC;

-- Crecimiento acumulado de ventas en el tiempo
SELECT
    order_date,
    total_amount,
    SUM(total_amount) OVER (ORDER BY order_date) AS cumulative_revenue
FROM orders
WHERE status = 'delivered'
ORDER BY order_date;