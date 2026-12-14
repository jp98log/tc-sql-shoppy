-- Proyecto: Shoppy
-- Parte III: BigQuery
-- Creación de las tablas del modelo relacional

CREATE OR REPLACE TABLE `shoppy.Proveedor` (
    Id_proveedor INT64 NOT NULL,
    Nombre STRING NOT NULL,
    `Dirección` STRING NOT NULL,
    Ciudad STRING NOT NULL,
    Provincia STRING NOT NULL,
    PRIMARY KEY (Id_proveedor) NOT ENFORCED
);

CREATE OR REPLACE TABLE `shoppy.Pieza` (
    `Código_pieza` INT64 NOT NULL,
    Nombre STRING NOT NULL,
    Precio NUMERIC NOT NULL,
    PRIMARY KEY (`Código_pieza`) NOT ENFORCED
);

CREATE OR REPLACE TABLE `shoppy.Categoría` (
    `Código_categoría` INT64 NOT NULL,
    Nombre STRING NOT NULL,
    PRIMARY KEY (`Código_categoría`) NOT ENFORCED
);

CREATE OR REPLACE TABLE `shoppy.Producto` (
    Id_producto INT64 NOT NULL,
    Nombre STRING NOT NULL,
    Color STRING NOT NULL,
    `Código_categoría` INT64 NOT NULL,
    PRIMARY KEY (Id_producto) NOT ENFORCED,
    FOREIGN KEY (`Código_categoría`)
        REFERENCES `shoppy.Categoría` (`Código_categoría`)
        NOT ENFORCED
);

CREATE OR REPLACE TABLE `shoppy.Mis_pedidos` (
    Id_pedido INT64 NOT NULL,
    Fecha DATE NOT NULL,
    Id_producto INT64 NOT NULL,
    Cantidad INT64 NOT NULL,
    Id_proveedor INT64 NOT NULL,
    PRIMARY KEY (Id_pedido) NOT ENFORCED,
    FOREIGN KEY (Id_producto)
        REFERENCES `shoppy.Producto` (Id_producto)
        NOT ENFORCED,
    FOREIGN KEY (Id_proveedor)
        REFERENCES `shoppy.Proveedor` (Id_proveedor)
        NOT ENFORCED
);

CREATE OR REPLACE TABLE `shoppy.Stock` (
    Id_pedido INT64 NOT NULL,
    `Código_pieza` INT64 NOT NULL,
    PRIMARY KEY (Id_pedido, `Código_pieza`) NOT ENFORCED,
    FOREIGN KEY (Id_pedido)
        REFERENCES `shoppy.Mis_pedidos` (Id_pedido)
        NOT ENFORCED,
    FOREIGN KEY (`Código_pieza`)
        REFERENCES `shoppy.Pieza` (`Código_pieza`)
        NOT ENFORCED
);
```