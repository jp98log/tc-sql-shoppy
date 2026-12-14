

-- TEST 1: Proveedores sin nombre
SELECT *
FROM Proveedor
WHERE Nombre IS NULL
   OR TRIM(Nombre) = '';


-- TEST 2: Existencia de proveedores sin direccion
SELECT *
FROM Proveedor
WHERE Dirección IS NULL OR TRIM(Dirección) = ''; -- TRIM elimina los espacios al principio y fianl de un texto


-- TEST 3: Precio de piezas igual o inferiores a 0
SELECT *
FROM Pieza
WHERE Precio <= 0;


-- TEST 4: Detectar pedido cuya cantidad sea igual o menor a 0
SELECT *
FROM Mis_pedidos
WHERE Cantidad <= 0;


-- TEST 5: Comprobar que todos los productos tengan una categoria existente 
SELECT p.*
FROM Producto AS p
LEFT JOIN "Categoría" AS c
    ON p."Código_categoría" = c."Código_categoría"
WHERE c."Código_categoría" IS NULL;


-- TEST 6: Comprobar que todos los pedidos tengan un proveedor existente
SELECT Mis_pedidos.*
FROM Mis_pedidos
LEFT JOIN Proveedor
    ON Mis_pedidos.Id_proveedor = Proveedor.Id_proveedor
WHERE Proveedor.Id_proveedor IS NULL;


-- TEST 7: PEdidos sin productos existentes
SELECT Mis_pedidos.*
FROM Mis_pedidos
LEFT JOIN Producto
    ON Mis_pedidos.Id_producto = Producto.Id_producto
WHERE Producto.Id_producto IS NULL;


-- TEST 8: Stock sin pedido o pieza existente
SELECT Stock.*
FROM Stock
LEFT JOIN Mis_pedidos
    ON Stock.Id_pedido = Mis_pedidos.Id_pedido
LEFT JOIN Pieza
    ON Stock.Código_pieza = Pieza.Código_pieza
WHERE Mis_pedidos.Id_pedido IS NULL 
    OR Pieza.Código_pieza IS NULL;


-- TEST 9: Fechas de pedidos invalidas
SELECT *
FROM Mis_pedidos
WHERE Fecha IS NULL
    OR TRIM(Fecha) = ''
    OR date(Fecha) IS NULL
    OR date(Fecha) > date('now');


-- TEST 10: Que no existan Proveedores con nombres duplicados
SELECT Nombre, COUNT(*) AS repeticiones
FROM Proveedor
GROUP BY Nombre
HAVING COUNT(*) > 1;


-- TEST 11: Que no se encuentren Direcciones dupliadas en Proveedor
SELECT Dirección, COUNT(*) AS repetidas
FROM Proveedor
GROUP BY Dirección
HAVING COUNT(*) > 1;


-- TEST 12: Que no existan Categorias duplicadas
SELECT Nombre, COUNT(*) AS duplicados
FROM Categoría
GROUP BY Nombre
HAVING COUNT(*) > 1;


-- TEST 13: No se encuentren Productos duplicados
SELECT Nombre, COUNT(*) AS repetidas
FROM Producto
GROUP BY Nombre
HAVING COUNT(*) > 1;


-- TEST 14: Inexistencia de piezas sin nombres
SELECT *
FROM Pieza
WHERE Nombre IS NULL
   OR TRIM(Nombre) = '';


-- TEST 15: Inexistencia de productos sin nombre o con nombre vacio
SELECT Nombre
FROM Producto
WHERE Nombre IS NULL
    OR TRIM(Nombre) = '';