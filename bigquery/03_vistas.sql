```sql
-- 1. Detalle de piezas recibidas
CREATE OR REPLACE VIEW `shoppy_dataset.vw_suministros_detalle` AS
SELECT
    mp.Id_pedido AS id_suministro,
    mp.Fecha AS fecha,
    DATE_TRUNC(mp.Fecha, MONTH) AS mes,
    pr.Id_proveedor AS id_proveedor,
    pr.Nombre AS proveedor,
    pr.Ciudad AS ciudad,
    pr.Provincia AS provincia,
    st.Código_pieza AS id_pieza,
    pi.Nombre AS pieza,
    prod.Color AS color,
    cat.Nombre AS categoria,
    CASE
        WHEN st.Código_pieza IS NULL THEN 0
        ELSE 1
    END AS cantidad,
    pi.Precio AS precio,
    CASE
        WHEN st.Código_pieza IS NULL THEN 0
        ELSE pi.Precio
    END AS importe
FROM `shoppy_dataset.Mis_pedidos` AS mp
JOIN `shoppy_dataset.Proveedor` AS pr
    ON mp.Id_proveedor = pr.Id_proveedor
JOIN `shoppy_dataset.Producto` AS prod
    ON mp.Id_producto = prod.Id_producto
JOIN `shoppy_dataset.Categoría` AS cat
    ON prod.Código_categoría = cat.Código_categoría
LEFT JOIN `shoppy_dataset.Stock` AS st
    ON mp.Id_pedido = st.Id_pedido
LEFT JOIN `shoppy_dataset.Pieza` AS pi
    ON st.Código_pieza = pi.Código_pieza;


-- 2. Resumen mensual por proveedor
CREATE OR REPLACE VIEW `shoppy_dataset.vw_resumen_mensual_proveedor` AS
SELECT
    mes,
    id_proveedor,
    proveedor,
    COUNT(DISTINCT id_suministro) AS lotes,
    SUM(cantidad) AS unidades,
    SUM(importe) AS importe
FROM `shoppy_dataset.vw_suministros_detalle`
GROUP BY
    mes,
    id_proveedor,
    proveedor;


-- 3. Riesgo de proveedor único por pieza
CREATE OR REPLACE VIEW `shoppy_dataset.vw_riesgo_proveedor_unico` AS
SELECT
    id_pieza,
    pieza,
    categoria,
    ANY_VALUE(proveedor) AS unico_proveedor,
    SUM(cantidad) AS unidades_totales,
    MAX(fecha) AS ultimo_suministro
FROM `shoppy_dataset.vw_suministros_detalle`
WHERE id_pieza IS NOT NULL
GROUP BY
    id_pieza,
    pieza,
    categoria
HAVING COUNT(DISTINCT id_proveedor) = 1;
```

