# Comparativa entre SQLite y BigQuery

## 1. Diferencias principales

| Aspecto | SQLite | BigQuery |
|---|---|---|
| Tipo de base de datos | Base de datos relacional local | Almacén de datos en la nube |
| Ubicación | Archivo `data/shoppy.db` | Proyecto `shoppy-tc-anisia`, dataset `shoppy` |
| Tipos de datos | INTEGER, TEXT, REAL | INT64, STRING, NUMERIC, DATE |
| Claves primarias | Se aplican en SQLite | Se declaran como `NOT ENFORCED` |
| Claves foráneas | Se aplican mediante restricciones | Se declaran como `NOT ENFORCED` |
| Fechas | Almacenadas como texto | Almacenadas como DATE |
| Consultas | SQL de SQLite | GoogleSQL |
| Coste | Uso local, sin coste por consulta | Se mide según los datos procesados |

## 2. Resultado de la migración

Se migraron correctamente las seis tablas:

| Tabla | Registros |
|---|---:|
| Proveedor | 30 |
| Pieza | 100 |
| Categoría | 6 |
| Producto | 20 |
| Mis_pedidos | 30 |
| Stock | 3.000 |
| **Total** | **3.186** |

Los recuentos de registros coinciden entre SQLite y BigQuery.

## 3. Calidad de los datos

Se ejecutaron pruebas para comprobar:
- Claves primarias duplicadas.
- Claves compuestas duplicadas.
- Relaciones entre tablas sin correspondencia.
- Precios no válidos.
- Fechas no válidas.
- Número de registros de cada tabla.

Las pruebas no detectaron duplicados, relaciones huérfanas ni valores inválidos. Los recuentos de las seis tablas coincidieron con SQLite.

## 4. Consultas y costes

Se ejecutaron cinco consultas analíticas en BigQuery. Los costes estimados estuvieron entre 0,000047 y 0,000049 GB procesados por consulta.

## 5. Conclusiones

La migración permitió reproducir el modelo de SQLite en BigQuery y realizar consultas analíticas sobre los datos desde la nube.

Una diferencia importante es que BigQuery permite declarar claves primarias y foráneas como `NOT ENFORCED`, por lo que es necesario comprobar la integridad de los datos mediante tests.

También se observó que la tabla `Stock` contiene la relación entre pedidos y piezas, pero no dispone de una columna propia para indicar la cantidad de cada pieza. Por ello, la cantidad utilizada en las vistas procede de `Mis_pedidos.Cantidad` y representa la cantidad del pedido, no una cantidad individual por pieza.
