PRAGMA foreign_keys = ON;

CREATE TABLE Proveedor (
    Id_proveedor INTEGER PRIMARY KEY,
    Nombre       TEXT NOT NULL UNIQUE,
    Dirección    TEXT NOT NULL UNIQUE,
    Ciudad       TEXT NOT NULL UNIQUE,
    Provincia    TEXT NOT NULL UNIQUE
);

CREATE TABLE Pieza (
    Código_pieza INTEGER PRIMARY KEY,
    Nombre   TEXT NOT NULL UNIQUE,
    Precio   REAL NOT NULL
);

CREATE TABLE Categoría (
    Id_categoría INTEGER PRIMARY KEY,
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
    Cantidad INTEGER NOT NULL,
    Id_proveedor INTEGER NOT NULL,
    FOREIGN KEY (Id_producto) REFERENCES Producto(Id_producto),
    
    
    FOREIGN KEY (Id_proveedor) REFERENCES Proveedor(Id_proveedor)
);

CREATE TABLE Stock (
    Id_pedido INTEGER PRIMARY KEY,
    FOREIGN KEY (Id_pedido) REFERENCES Mis_pedidos(Id_pedido)
    Código_pieza INTEGER NOT NULL,
    FOREIGN KEY (Código_pieza) REFERENCES Pieza(Código_pieza)

)
