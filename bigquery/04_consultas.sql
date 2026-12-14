```sql
-- 6. Proveedores ordenados por número de pedidos
SELECT
    p.Id_proveedor,
    p.Nombre,
    COUNT(mp.Id_pedido) AS total_pedidos
FROM `shoppy_dataset.Proveedor` p
LEFT JOIN `shoppy_dataset.Mis_pedidos` mp
    ON p.Id_proveedor = mp.Id_proveedor
GROUP BY p.Id_proveedor, p.Nombre
ORDER BY total_pedidos DESC;


-- 7. Piezas más utilizadas en los suministros
SELECT
    pi.Código_pieza,
    pi.Nombre,
    COUNT(s.Id_pedido) AS numero_suministros
FROM `shoppy_dataset.Pieza` pi
LEFT JOIN `shoppy_dataset.Stock` s
    ON pi.Código_pieza = s.Código_pieza
GROUP BY pi.Código_pieza, pi.Nombre
ORDER BY numero_suministros DESC;


-- 8. Unidades pedidas por categoría de producto
SELECT
    c.Nombre AS categoria,
    SUM(mp.Cantidad) AS total_unidades_pedidas
FROM `shoppy_dataset.Mis_pedidos` mp
JOIN `shoppy_dataset.Producto` pr
    ON mp.Id_producto = pr.Id_producto
JOIN `shoppy_dataset.Categoría` c
    ON pr.Código_categoría = c.Código_categoría
GROUP BY c.Nombre
ORDER BY total_unidades_pedidas DESC;
```