-- TEST 1: Claves primarias duplicadas en Proveedor
SELECT Id_proveedor, COUNT(*) AS total
FROM `shoppy.Proveedor`
GROUP BY Id_proveedor
HAVING COUNT(*) > 1;

-- TEST 2: Claves primarias duplicadas en Pieza
SELECT `Código_pieza`, COUNT(*) AS total
FROM `shoppy.Pieza`
GROUP BY `Código_pieza`
HAVING COUNT(*) > 1;

-- TEST 3: Claves primarias duplicadas en Categoría
SELECT `Código_categoría`, COUNT(*) AS total
FROM `shoppy.Categoría`
GROUP BY `Código_categoría`
HAVING COUNT(*) > 1;

-- TEST 4: Claves primarias duplicadas en Producto
SELECT Id_producto, COUNT(*) AS total
FROM `shoppy.Producto`
GROUP BY Id_producto
HAVING COUNT(*) > 1;

-- TEST 5: Claves primarias duplicadas en Mis_pedidos
SELECT Id_pedido, COUNT(*) AS total
FROM `shoppy.Mis_pedidos`
GROUP BY Id_pedido
HAVING COUNT(*) > 1;

-- TEST 6: Claves compuestas duplicadas en Stock
SELECT Id_pedido, `Código_pieza`, COUNT(*) AS total
FROM `shoppy.Stock`
GROUP BY Id_pedido, `Código_pieza`
HAVING COUNT(*) > 1;

-- TEST 7: Productos sin categoría existente
SELECT pr.Id_producto
FROM `shoppy.Producto` pr
LEFT JOIN `shoppy.Categoría` c
ON pr.`Código_categoría` = c.`Código_categoría`
WHERE c.`Código_categoría` IS NULL;

-- TEST 8: Pedidos sin proveedor existente
SELECT mp.Id_pedido
FROM `shoppy.Mis_pedidos` mp
LEFT JOIN `shoppy.Proveedor` pr
ON mp.Id_proveedor = pr.Id_proveedor
WHERE pr.Id_proveedor IS NULL;

-- TEST 9: Pedidos sin producto existente
SELECT mp.Id_pedido
FROM `shoppy.Mis_pedidos` mp
LEFT JOIN `shoppy.Producto` pr
ON mp.Id_producto = pr.Id_producto
WHERE pr.Id_producto IS NULL;

-- TEST 10: Stock sin pedido existente
SELECT st.Id_pedido
FROM `shoppy.Stock` st
LEFT JOIN `shoppy.Mis_pedidos` mp
ON st.Id_pedido = mp.Id_pedido
WHERE mp.Id_pedido IS NULL;

-- TEST 11: Stock sin pieza existente
SELECT st.`Código_pieza`
FROM `shoppy.Stock` st
LEFT JOIN `shoppy.Pieza` p
ON st.`Código_pieza` = p.`Código_pieza`
WHERE p.`Código_pieza` IS NULL;

-- TEST 12: Precios no válidos
SELECT `Código_pieza`, Nombre, Precio
FROM `shoppy.Pieza`
WHERE Precio IS NULL OR Precio <= 0;

-- TEST 13: Fechas de pedidos no válidas
SELECT Id_pedido, Fecha
FROM `shoppy.Mis_pedidos`
WHERE Fecha IS NULL OR Fecha > CURRENT_DATE();

-- TEST 14: Número de registros de las seis tablas
SELECT 'Proveedor' AS tabla, COUNT(*) AS total FROM `shoppy.Proveedor`
UNION ALL
SELECT 'Pieza', COUNT(*) FROM `shoppy.Pieza`
UNION ALL
SELECT 'Categoría', COUNT(*) FROM `shoppy.Categoría`
UNION ALL
SELECT 'Producto', COUNT(*) FROM `shoppy.Producto`
UNION ALL
SELECT 'Mis_pedidos', COUNT(*) FROM `shoppy.Mis_pedidos`
UNION ALL
SELECT 'Stock', COUNT(*) FROM `shoppy.Stock`;