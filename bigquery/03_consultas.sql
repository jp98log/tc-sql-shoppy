```sql
-- 1. Número de proveedores por provincia
SELECT
    Provincia,
    COUNT(*) AS total_proveedores
FROM `shoppy_dataset.Proveedor`
GROUP BY Provincia
ORDER BY total_proveedores DESC;


-- 2. Número de productos por categoría
SELECT
    c.Nombre AS categoria,
    COUNT(p.Id_producto) AS total_productos
FROM `shoppy_dataset.Producto` p
JOIN `shoppy_dataset.Categoría` c
    ON p.Código_categoría = c.Código_categoría
GROUP BY c.Nombre
ORDER BY total_productos DESC;


-- 3. Importe total de piezas suministradas por proveedor
SELECT
    pr.Id_proveedor,
    pr.Nombre AS proveedor,
    SUM(p.Precio) AS importe_total
FROM `shoppy_dataset.Mis_pedidos` mp
JOIN `shoppy_dataset.Proveedor` pr
    ON mp.Id_proveedor = pr.Id_proveedor
JOIN `shoppy_dataset.Stock` s
    ON mp.Id_pedido = s.Id_pedido
JOIN `shoppy_dataset.Pieza` p
    ON s.Código_pieza = p.Código_pieza
GROUP BY pr.Id_proveedor, pr.Nombre
ORDER BY importe_total DESC;


-- 4. Evolución mensual de pedidos
SELECT
    FORMAT_DATE('%Y-%m', Fecha) AS mes,
    COUNT(*) AS total_pedidos
FROM `shoppy_dataset.Mis_pedidos`
GROUP BY mes
ORDER BY mes;


-- 5. Proveedores que suministran piezas de más de una categoría
SELECT
    pr.Id_proveedor,
    pr.Nombre AS proveedor,
    COUNT(DISTINCT prod.Código_categoría) AS total_categorias
FROM `shoppy_dataset.Mis_pedidos` mp
JOIN `shoppy_dataset.Proveedor` pr
    ON mp.Id_proveedor = pr.Id_proveedor
JOIN `shoppy_dataset.Producto` prod
    ON mp.Id_producto = prod.Id_producto
JOIN `shoppy_dataset.Stock` s
    ON mp.Id_pedido = s.Id_pedido
GROUP BY pr.Id_proveedor, pr.Nombre
HAVING COUNT(DISTINCT prod.Código_categoría) > 1
ORDER BY total_categorias DESC;
```
