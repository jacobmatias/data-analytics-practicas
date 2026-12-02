```sql
-- Motor: SQL Server
-- Proyecto: Ventas_Tech_DB (TechStore)
-- Módulo 5: Consultas con JOINs

-- ============================================================
-- CONSULTA 1: Vista base del proyecto (INNER JOIN)
-- Propósito: combinar ventas, clientes, productos y categorías
-- para generar una vista general que pueda utilizarse en Power BI.
-- ============================================================

SELECT
    v.fecha_venta,
    c.id_cliente,
    c.nombre AS nombre_cliente,
    c.ciudad,
    p.id_producto,
    p.nombre_producto,
    cat.nombre_categoria,
    v.cantidad,
    v.precio_unitario,
    (v.cantidad * v.precio_unitario) AS total_venta
FROM ventas v
INNER JOIN clientes c
    ON v.id_cliente = c.id_cliente
INNER JOIN productos p
    ON v.id_producto = p.id_producto
INNER JOIN categorias cat
    ON p.id_categoria = cat.id_categoria
ORDER BY v.fecha_venta;

-- Hallazgo: las 10 ventas registradas se relacionan correctamente
-- con sus clientes, productos y categorías. Se dispone de ciudad
-- y categoría como dimensiones para analizar las ventas en Power BI.


-- ============================================================
-- CONSULTA 2: Clientes sin ventas (LEFT JOIN)
-- Propósito: identificar clientes registrados que nunca compraron
-- para que el área de CRM pueda realizar acciones de seguimiento.
-- ============================================================

SELECT
    c.nombre,
    c.email,
    c.fecha_registro
FROM clientes c
LEFT JOIN ventas v
    ON c.id_cliente = v.id_cliente
WHERE v.id_cliente IS NULL;

-- Hallazgo: no se encontraron clientes sin compras (0 registros).
-- Todos los clientes registrados realizaron al menos una compra,
-- por lo que no hay clientes pendientes de seguimiento por primera compra.


-- ============================================================
-- CONSULTA 3: Productos sin ventas (LEFT JOIN)
-- Propósito: identificar productos del catálogo que no registran
-- ventas para que el área de producto pueda evaluar su rendimiento.
-- ============================================================

SELECT
    p.nombre_producto,
    cat.nombre_categoria,
    p.precio
FROM productos p
INNER JOIN categorias cat
    ON p.id_categoria = cat.id_categoria
LEFT JOIN ventas v
    ON p.id_producto = v.id_producto
WHERE v.id_producto IS NULL;

-- Hallazgo: no se encontraron productos sin ventas (0 registros).
-- Los 6 productos del catálogo registraron al menos una venta,
-- por lo que todos tienen movimiento comercial.


-- ============================================================
-- CONSULTA 4: Consolidado por canal (UNION ALL)
-- Propósito: comparar la facturación de dos períodos de marzo,
-- identificándolos mediante una columna de origen creada manualmente.
-- ============================================================

SELECT
    canal,
    SUM(total) AS total_canal
FROM (
    SELECT
        fecha_venta,
        cantidad * precio_unitario AS total,
        'Primera etapa' AS canal
    FROM ventas
    WHERE fecha_venta >= '20240305'
      AND fecha_venta <= '20240310'

    UNION ALL

    SELECT
        fecha_venta,
        cantidad * precio_unitario AS total,
        'Segunda etapa' AS canal
    FROM ventas
    WHERE fecha_venta > '20240310'
      AND fecha_venta <= '20240315'

) AS consolidado
GROUP BY canal
ORDER BY total_canal DESC;

-- Hallazgo: la primera etapa generó $3.620 y la segunda etapa
-- generó $2.824. La primera etapa concentró la mayor facturación,
-- con una diferencia de $796 respecto de la segunda.
```
