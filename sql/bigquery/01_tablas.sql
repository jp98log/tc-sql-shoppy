
-- Proyecto: Shoppy
-- Parte III: BigQuery
-- Creación de las tablas del modelo relacional

-- Sustituir shoppy_dataset por el nombre del dataset
-- que creemos en BigQuery.

CREATE TABLE IF NOT EXISTS `shoppy_dataset.Proveedor` (
    Id_proveedor INT64 NOT NULL,
    Nombre STRING NOT NULL,
    Dirección STRING NOT NULL,
    Ciudad STRING NOT NULL,
    Provincia STRING NOT NULL
);

CREATE TABLE IF NOT EXISTS `shoppy_dataset.Pieza` (
    Código_pieza INT64 NOT NULL,
    Nombre STRING NOT NULL,
    Precio NUMERIC NOT NULL
);

CREATE TABLE IF NOT EXISTS `shoppy_dataset.Categoría` (
    Código_categoría INT64 NOT NULL,
    Nombre STRING NOT NULL
);

CREATE TABLE IF NOT EXISTS `shoppy_dataset.Producto` (
    Id_producto INT64 NOT NULL,
    Nombre STRING NOT NULL,
    Color STRING NOT NULL,
    Código_categoría INT64 NOT NULL
);

CREATE TABLE IF NOT EXISTS `shoppy_dataset.Mis_pedidos` (
    Id_pedido INT64 NOT NULL,
    Fecha DATE NOT NULL,
    Id_producto INT64 NOT NULL,
    Cantidad INT64 NOT NULL,
    Id_proveedor INT64 NOT NULL
);

CREATE TABLE IF NOT EXISTS `shoppy_dataset.Stock` (
    Id_pedido INT64 NOT NULL,
    Código_pieza INT64 NOT NULL
);

