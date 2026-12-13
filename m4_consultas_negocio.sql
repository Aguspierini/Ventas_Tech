USE Ventas_Tech_DB;

SELECT * FROM categorias;
SELECT * FROM ventas;
SELECT * FROM clientes;
SELECT * FROM productos;

--CONSULTA 1 - Resumen ejecutivo mensual
SELECT
    MONTH(fecha_venta) AS mes,
    SUM(cantidad * precio_unitario) AS total_facturado,
    COUNT(DISTINCT id_venta) AS cantidad_pedidos,
    AVG(cantidad * precio_unitario) AS ticket_promedio
FROM ventas
GROUP BY MONTH(fecha_venta)
ORDER BY mes;

--CONSULTA 2 - Ranking de productos
SELECT TOP 5
    id_producto,
    SUM(cantidad) AS unidades_vendidas,
    SUM(cantidad * precio_unitario) AS total_facturado
FROM ventas
GROUP BY id_producto
ORDER BY total_facturado DESC;

--CONSULTA 3 - Clientes recurrentes
SELECT
    id_cliente,
    COUNT(*) AS cantidad_pedidos,
    SUM(cantidad * precio_unitario) AS total_gastado
FROM ventas
GROUP BY id_cliente
HAVING COUNT(*) > 1
ORDER BY total_gastado DESC;

--CONSULTA 4 - Productos por encima/por debajo del promedio
WITH FacturacionProductos AS (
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
            FROM FacturacionProductos
        )
        THEN 'Por encima'
        ELSE 'Por debajo'
    END AS comparacion_promedio
FROM FacturacionProductos
ORDER BY total_facturado DESC;

-- BLOQUE DE CIERRE:
-- Durante marzo del 2024 se facturaron 6444 en un total de 10 pedidos con un promedio facturado de 644,40.
-- El producto 1 "Laptop 15 Pro" lidera el ranking de facturación con 3600, representando aproximadamente el 55,9% del total facturado.
-- El cliente 1 "María López" es el que más gastó, con un total de 2640 en 2 pedidos, seguido por el cliente 5, que gastó 2100 en 2 pedidos.