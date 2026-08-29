--MiniStore - Soluciones con Outer JOINs
--Autor: Santiago Rodriguez Otaño
--Fecha: 29/8/26
-----------------------------------------------------
--Consulta 1:LEFT JOIN
-- Pregunta de negocio: ¿Qué productos del catálogo nunca fueron vendidos?
-- Mostrá todos los productos y sus ventas asociadas.
-- Los productos sin ventas aparecerán con NULL en las columnas de ventas.
SELECT productos.producto_id,productos.nombre
FROM productos
LEFT JOIN ventas
ON Productos.Producto_id=ventas.producto_id
WHERE ventas.venta_id IS NULL;
-- ── CONSULTA 2: RIGHT JOIN ────────────────
-- Pregunta de negocio: ¿Existen ventas registradas con productos
-- que no figuran en nuestro catálogo? (posible error de carga de datos)
-- Los registros huérfanos aparecerán con NULL en las columnas de productos.
SELECT Ventas.Producto_id, Productos.nombre, Ventas.venta_id
FROM Productos 
RIGHT JOIN ventas
ON Productos.producto_id=ventas.producto_id
WHERE Productos.producto_id IS NULL;
-- ── CONSULTA 3: FULL OUTER JOIN ───────────
-- Pregunta de negocio: Vista completa de auditoría que muestre
-- todos los productos y todas las ventas sin perder ninguna fila,
-- identificando tanto productos sin ventas como ventas sin producto.
SELECT productos.producto_id,productos.nombre,ventas.venta_id
FROM Productos
FULL OUTER JOIN Ventas
ON productos.producto_id=ventas.producto_id;
