-- ============================================
-- 04 - Subqueries y CTEs (esto impresiona!)
-- ============================================

-- Productos que cuestan más que el promedio
SELECT name, price
FROM products
WHERE price > (SELECT AVG(price) FROM products)
ORDER BY price DESC;


-- CTE: Resumen mensual de ventas
WITH monthly_sales AS (
    SELECT
        strftime('%Y-%m', order_date) AS mes,
        COUNT(*) AS num_ordenes,
        SUM(total_amount) AS revenue
    FROM orders
    WHERE status != 'cancelled'
    GROUP BY strftime('%Y-%m', order_date)
)
SELECT
    mes,
    num_ordenes,
    revenue,
    ROUND(CAST(revenue AS FLOAT) / num_ordenes, 2) AS promedio_por_orden
FROM monthly_sales
ORDER BY mes;

-- CTE: Clientes con más de 1 orden (clientes recurrentes)
WITH repeat_customers AS (
    SELECT customer_id, COUNT(*) AS order_count
    FROM orders
    WHERE status != 'cancelled'
    GROUP BY customer_id
    HAVING COUNT(*) > 1
)
SELECT
    c.name,
    rc.order_count,
    c.country
FROM customers c
INNER JOIN repeat_customers rc ON c.customer_id = rc.customer_id
ORDER BY rc.order_count DESC;