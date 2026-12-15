-- 1. Cinco proveedores con mayor importe en 2025
SELECT
    proveedor,
    SUM(importe) AS importe_total
FROM `shoppy.vw_suministros_detalle`
WHERE EXTRACT(YEAR FROM fecha) = 2025
GROUP BY proveedor
ORDER BY importe_total DESC
LIMIT 5;

-- 2. Unidades suministradas por categoría y año
SELECT
    categoria,
    EXTRACT(YEAR FROM fecha) AS anio,
    SUM(cantidad) AS unidades
FROM `shoppy.vw_suministros_detalle`
GROUP BY categoria, anio
ORDER BY anio, categoria;

-- 3. Diez piezas de riesgo con más unidades
SELECT
    pieza,
    categoria,
    unico_proveedor,
    unidades_totales
FROM `shoppy.vw_riesgo_proveedor_unico`
ORDER BY unidades_totales DESC
LIMIT 10;

-- 4. Diez piezas con más días sin suministro
WITH ultimos AS (
    SELECT
        id_pieza,
        pieza,
        categoria,
        MAX(fecha) AS ultimo_suministro
    FROM `shoppy.vw_suministros_detalle`
    GROUP BY id_pieza, pieza, categoria
)
SELECT
    pieza,
    categoria,
    ultimo_suministro,
    DATE_DIFF(
        DATE '2026-11-30',
        ultimo_suministro,
        DAY
    ) AS dias_sin_suministro
FROM ultimos
ORDER BY dias_sin_suministro DESC
LIMIT 10;


-- 5. Proveedor principal de cada categoría
SELECT
    categoria,
    proveedor,
    importe_total
FROM (
    SELECT
        categoria,
        proveedor,
        SUM(importe) AS importe_total
    FROM `shoppy.vw_suministros_detalle`
    GROUP BY categoria, proveedor
)
QUALIFY ROW_NUMBER() OVER (
    PARTITION BY categoria
    ORDER BY importe_total DESC
) = 1
ORDER BY categoria;