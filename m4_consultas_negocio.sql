--CONSULTA 1

select SUM(cantidad * precio_unitario) as total_facturado,
	   COUNT(*) AS cantidad_pedidos,
	   MONTH(fecha_venta) as mes,
	   AVG(cantidad * precio_unitario) as ticket_promedio
from ventas
GROUP BY MONTH(fecha_venta);


--CONSULTA 2

SELECT TOP 5
    id_producto,
    SUM(cantidad) AS unidades_vendidas,
    SUM(cantidad * precio_unitario) AS total_facturado
FROM ventas
GROUP BY id_producto
ORDER BY total_facturado DESC;

--CONSULTA 3

SELECT
    id_cliente,
    COUNT(*) AS cantidad_pedidos,
    SUM(cantidad * precio_unitario) AS total_gastado
FROM ventas
GROUP BY id_cliente
HAVING COUNT(*) > 1;


--CONSULTA 4
;WITH TotalesPorProducto AS (
    SELECT
        id_producto,
        SUM(cantidad * precio_unitario) AS total_facturado
    FROM ventas
    GROUP BY id_producto
)
SELECT
    id_producto,
    total_facturado,
    CASE
        WHEN total_facturado > (
            SELECT AVG(total_facturado)
            FROM TotalesPorProducto
        )
        THEN 'Por encima'
        ELSE 'Por debajo'
    END AS comparacion_promedio
FROM TotalesPorProducto
ORDER BY total_facturado DESC;


-- ==========================================
-- HALLAZGOS DEL ANÁLISIS
-- ==========================================

-- 1. El producto 1 fue el que mayor facturación generó.

-- 2. Se identificaron 5 clientes recurrentes
--    que realizaron más de un pedido.

-- 3. El producto 1 generó una facturación
--    superior al promedio de los productos.
