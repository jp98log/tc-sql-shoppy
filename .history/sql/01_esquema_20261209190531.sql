PRAGMA foreign_keys = ON;

CREATE TABLE Proveedor (
    Id_proveedor INTEGER PRIMARY KEY,
    Nombre       TEXT NOT NULL UNIQUE,
    Dirección    TEXT NOT NULL UNIQUE,
    Ciudad       TEXT NOT NULL,
    Provincia    TEXT NOT NULL
);

CREATE TABLE Pieza (
    Código_pieza INTEGER PRIMARY KEY,
    Nombre   TEXT NOT NULL,
    Precio   REAL NOT NULL CHECK (Precio > 0)
);

CREATE TABLE Categoría (
    Código_categoría INTEGER PRIMARY KEY,
    Nombre       TEXT NOT NULL UNIQUE
);

CREATE TABLE Producto (
    Id_producto INTEGER PRIMARY KEY,
    Nombre      TEXT NOT NULL UNIQUE,
    Color       TEXT NOT NULL,
    Código_categoría INTEGER NOT NULL,
    FOREIGN KEY (Código_categoría) REFERENCES Categoría(Código_categoría)
);

CREATE TABLE Mis_pedidos (
    Id_pedido INTEGER PRIMARY KEY,
    Fecha     TEXT NOT NULL,
    Id_producto INTEGER NOT NULL,
    Cantidad INTEGER NOT NULL CHECK (Cantidad > 0),
    Id_proveedor INTEGER NOT NULL,
    FOREIGN KEY (Id_producto) REFERENCES Producto(Id_producto),
    FOREIGN KEY (Id_proveedor) REFERENCES Proveedor(Id_proveedor)
);

CREATE TABLE Stock (
    Id_pedido    INTEGER NOT NULL,
    Código_pieza INTEGER NOT NULL,
    PRIMARY KEY (Id_pedido, Código_pieza),
    FOREIGN KEY (Id_pedido)    REFERENCES Mis_pedidos(Id_pedido),
    FOREIGN KEY (Código_pieza) REFERENCES Pieza(Código_pieza)
);
