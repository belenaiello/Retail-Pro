-- ══════════════════════════════════════════
-- RetailPro - Consultas SQL de Negocio
-- Autor: Belen Aiello
-- Módulo 4
-- ══════════════════════════════════════════
-- =========================================
-- Consulta 1 - Resumen ejecutivo mensual
-- =========================================
SELECT
    MONTH(fecha_venta) AS mes,
    SUM(cantidad * precio_unitario) AS total_facturado,
    COUNT(id_venta) AS cantidad_pedidos,
    AVG(cantidad * precio_unitario) AS ticket_promedio
FROM ventas
GROUP BY MONTH(fecha_venta)
ORDER BY mes;
-- =========================================
-- Consulta 2 - Ranking de productos
-- =========================================

SELECT TOP 5
    id_producto,
    SUM(cantidad) AS unidades_vendidas,
    SUM(cantidad * precio_unitario) AS total_facturado
FROM ventas
GROUP BY id_producto
ORDER BY total_facturado DESC;

-- =========================================
-- Consulta 3 - Clientes recurrentes
-- =========================================

SELECT
    id_cliente,
    COUNT(id_venta) AS cantidad_pedidos,
    SUM(cantidad * precio_unitario) AS total_gastado
FROM ventas
GROUP BY id_cliente
HAVING COUNT(id_venta) > 1
ORDER BY total_gastado DESC;

-- =========================================
-- Consulta 4 - Meses por encima o por debajo
-- del promedio mensual
-- =========================================

SELECT
    MONTH(fecha_venta) AS mes,
    SUM(cantidad * precio_unitario) AS total_facturado,
    CASE
        WHEN SUM(cantidad * precio_unitario) >
             (
                SELECT AVG(total_mes)
                FROM (
                    SELECT
                        SUM(cantidad * precio_unitario) AS total_mes
                    FROM ventas
                    GROUP BY MONTH(fecha_venta)
                ) AS promedio_mensual
             )
        THEN 'Por encima'
        ELSE 'Por debajo'
    END AS comparacion_promedio
FROM ventas
GROUP BY MONTH(fecha_venta);

-- =========================================
-- Hallazgos
-- =========================================

-- El producto con id_producto = 1 es el que genera la mayor facturación.
-- Los clientes 1, 2, 3, 4 y 5 realizaron más de un pedido, por lo que son clientes recurrentes.
-- Todas las ventas registradas corresponden al mes de marzo, por lo que el análisis mensual se concentra en un único período.