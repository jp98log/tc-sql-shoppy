

-- Proyecto: Shoppy
-- Parte III: BigQuery
-- Claves primarias y relaciones del modelo

CREATE TABLE IF NOT EXISTS `shoppy_dataset.Proveedor` (
    Id_proveedor INT64 NOT NULL,
    Nombre STRING NOT NULL,
    Dirección STRING NOT NULL,
    Ciudad STRING NOT NULL,
    Provincia STRING NOT NULL,
    CONSTRAINT pk_proveedor PRIMARY KEY (Id_proveedor) NOT ENFORCED
);

CREATE TABLE IF NOT EXISTS `shoppy_dataset.Pieza` (
    Código_pieza INT64 NOT NULL,
    Nombre STRING NOT NULL,
    Precio NUMERIC NOT NULL,
    CONSTRAINT pk_pieza PRIMARY KEY (Código_pieza) NOT ENFORCED
);

CREATE TABLE IF NOT EXISTS `shoppy_dataset.Categoría` (
    Código_categoría INT64 NOT NULL,
    Nombre STRING NOT NULL,
    CONSTRAINT pk_categoria PRIMARY KEY (Código_categoría) NOT ENFORCED
);

CREATE TABLE IF NOT EXISTS `shoppy_dataset.Producto` (
    Id_producto INT64 NOT NULL,
    Nombre STRING NOT NULL,
    Color STRING NOT NULL,
    Código_categoría INT64 NOT NULL,
    CONSTRAINT pk_producto PRIMARY KEY (Id_producto) NOT ENFORCED,
    CONSTRAINT fk_producto_categoria
        FOREIGN KEY (Código_categoría)
        REFERENCES `shoppy_dataset.Categoría` (Código_categoría)
        NOT ENFORCED
);

CREATE TABLE IF NOT EXISTS `shoppy_dataset.Mis_pedidos` (
    Id_pedido INT64 NOT NULL,
    Fecha DATE NOT NULL,
    Id_producto INT64 NOT NULL,
    Cantidad INT64 NOT NULL,
    Id_proveedor INT64 NOT NULL,
    CONSTRAINT pk_pedidos PRIMARY KEY (Id_pedido) NOT ENFORCED,
    CONSTRAINT fk_pedidos_producto
        FOREIGN KEY (Id_producto)
        REFERENCES `shoppy_dataset.Producto` (Id_producto)
        NOT ENFORCED,
    CONSTRAINT fk_pedidos_proveedor
        FOREIGN KEY (Id_proveedor)
        REFERENCES `shoppy_dataset.Proveedor` (Id_proveedor)
        NOT ENFORCED
);

CREATE TABLE IF NOT EXISTS `shoppy_dataset.Stock` (
    Id_pedido INT64 NOT NULL,
    Código_pieza INT64 NOT NULL,
    CONSTRAINT pk_stock PRIMARY KEY (Id_pedido, Código_pieza) NOT ENFORCED,
    CONSTRAINT fk_stock_pedido
        FOREIGN KEY (Id_pedido)
        REFERENCES `shoppy_dataset.Mis_pedidos` (Id_pedido)
        NOT ENFORCED,
    CONSTRAINT fk_stock_pieza
        FOREIGN KEY (Código_pieza)
        REFERENCES `shoppy_dataset.Pieza` (Código_pieza)
        NOT ENFORCED
);

