```sql
-- 1. Detalle de suministros
CREATE OR REPLACE VIEW `shoppy.vw_suministros_detalle` AS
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
    mp.Cantidad AS cantidad,
    pi.Precio AS precio,
    mp.Cantidad * pi.Precio AS importe
FROM `shoppy.Mis_pedidos` AS mp
JOIN `shoppy.Proveedor` AS pr
    ON mp.Id_proveedor = pr.Id_proveedor
JOIN `shoppy.Producto` AS prod
    ON mp.Id_producto = prod.Id_producto
JOIN `shoppy.Categoría` AS cat
    ON prod.Código_categoría = cat.Código_categoría
JOIN `shoppy.Stock` AS st
    ON mp.Id_pedido = st.Id_pedido
JOIN `shoppy.Pieza` AS pi
    ON st.Código_pieza = pi.Código_pieza;


-- 2. Resumen mensual por proveedor
CREATE OR REPLACE VIEW `shoppy.vw_resumen_mensual_proveedor` AS
SELECT
    mes,
    id_proveedor,
    proveedor,
    COUNT(DISTINCT id_suministro) AS lotes,
    SUM(cantidad) AS unidades,
    SUM(importe) AS importe
FROM `shoppy.vw_suministros_detalle`
GROUP BY
    mes,
    id_proveedor,
    proveedor;


-- 3. Riesgo de proveedor único por pieza
CREATE OR REPLACE VIEW `shoppy.vw_riesgo_proveedor_unico` AS
SELECT
    id_pieza,
    pieza,
    categoria,
    ANY_VALUE(proveedor) AS unico_proveedor,
    SUM(cantidad) AS unidades_totales,
    MAX(fecha) AS ultimo_suministro
FROM `shoppy.vw_suministros_detalle`
GROUP BY
    id_pieza,
    pieza,
    categoria
HAVING COUNT(DISTINCT id_proveedor) = 1;
```

