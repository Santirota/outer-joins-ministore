1. ¿Por qué usaste LEFT JOIN para la Consulta 1 y no INNER JOIN? ¿Qué se perdería si usaras INNER JOIN?

Usé LEFT JOIN porque necesitaba conservar todos los productos del catálogo, incluso aquellos que nunca tuvieron una venta asociada. Al no encontrar una coincidencia en la tabla ventas, las columnas correspondientes a esa tabla aparecen como NULL.

Si hubiera usado INNER JOIN, solamente aparecerían los productos que tienen al menos una venta registrada. Por lo tanto, se perderían justamente los productos que nunca fueron vendidos, que son los que buscamos detectar en esta consulta.

⸻

2. ¿Por qué usaste RIGHT JOIN para la Consulta 2? ¿Qué tabla está a la izquierda y cuál a la derecha?

Usé RIGHT JOIN porque quería conservar todas las filas de la tabla ventas, incluso aquellas cuyo producto_id no tenga coincidencia en la tabla productos.

En mi consulta, la tabla productos está a la izquierda y la tabla ventas está a la derecha:

FROM productos
RIGHT JOIN ventas

Por eso el RIGHT JOIN mantiene todas las ventas. Si alguna venta tiene un producto_id que no existe en el catálogo, las columnas provenientes de productos aparecen como NULL.

⸻

3. ¿Qué representan los valores NULL en cada resultado?

Los valores NULL indican que el JOIN no encontró una fila correspondiente en la otra tabla.

En la Consulta 1, si ventas.venta_id es NULL, significa que existe el producto en el catálogo pero no existe ninguna venta asociada a ese producto.

En la Consulta 2, si productos.producto_id es NULL, significa que existe una venta registrada, pero el producto indicado en esa venta no se encuentra en el catálogo. En este ejercicio ocurre con una venta que tiene producto_id = 999.

⸻

4. ¿Cuándo usarías FULL OUTER JOIN en un caso real de negocio?

Usaría FULL OUTER JOIN cuando quisiera comparar dos fuentes de información sin perder registros de ninguna de las dos.

Por ejemplo, una empresa podría comparar el catálogo de productos de su sistema de stock con las ventas registradas en otro sistema. Con FULL OUTER JOIN podría detectar tanto productos que existen en el catálogo pero nunca tuvieron ventas, como ventas asociadas a productos que no existen en el catálogo.

Esto puede servir para hacer una auditoría de datos y encontrar errores, inconsistencias o información faltante entre distintos sistemas.
