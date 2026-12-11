"""
Generador de datos sintéticos para el proyecto Shoppy.

Utilizo Faker para la generacion de datos ficticios.
"""
import random
import sqlite3
from pathlib import Path

from faker import Faker

# Creamos la conexion con la carpeta data
def crear_base_datos():
    ruta_db = Path("data/shoppy.db") # Anteriormente ya habia hecho una prueba 

    ruta_db.parent.mkdir(parents=True, exist_ok=True) # Crea la carpeta data si no existe

    if ruta_db.exists(): # Elimina la base de datos anterior si existe
        ruta_db.unlink()

    conexion = sqlite3.connect(ruta_db) # Crea una base de datos nueva


    with open("sql/01_esquema.sql", "r", encoding="utf-8") as archivo:
        esquema = archivo.read()

    conexion.executescript(esquema)
    conexion.close()

# Insertamos datos generados en las tablas correspondientes 
def insertar_datos(proveedores, categorias, piezas, productos, pedidos, stock):

    conexion = sqlite3.connect("data/shoppy.db")
    cursor = conexion.cursor()

    cursor.executemany("""
        INSERT INTO Proveedor
        (Id_proveedor, Nombre, Dirección, Ciudad, Provincia)
        VALUES(?, ?, ?, ?, ?)
    """,
    [
        (
            proveedor["Id_proveedor"],
            proveedor["Nombre"],
            proveedor["Dirección"],
            proveedor["Ciudad"],
            proveedor["Provincia"]
        )
        for proveedor in proveedores
    ])

    cursor.executemany("""
        INSERT INTO Categoría
        VALUES (?, ?)
    """, 
    [
        (
            categoria["Código_categoria"],
            categoria["Nombre"]
        )
        for categoria in categorias
    ])

    cursor.executemany("""
        INSERT INTO Pieza
        (Código_pieza, Nombre, Precio)
        VALUES (?, ?, ?)
    """, 
    [
        (
            pieza["Código_pieza"],
            pieza["Nombre"],
            pieza["Precio"]
        )
        for pieza in piezas
    ])

    cursor.executemany("""
        INSERT INTO Producto
        VALUES (?, ?, ?, ?)
    """,
    [
        (
            producto["Id_producto"],
            producto["Nombre"],
            producto["Color"],
            producto["Código_categoria"]
        )
        for producto in productos
    ])

    cursor.executemany("""
        INSERT INTO Mis_pedidos
        (Id_pedido, Fecha, Id_producto, Cantidad, Id_proveedor)
        VALUES(?, ?, ?, ?, ?)
    """,
    [
        (
            pedido["Id_pedido"],
            pedido["Fecha"],
            pedido["Id_producto"],
            pedido["Cantidad"],
            pedido["Id_proveedor"]
        )
        for pedido in pedidos
    ])

    cursor.executemany("""
        INSERT INTO Stock
        (Id_pedido, Código_pieza)
        VALUES (?, ?)
    """,
    [
        (
            almacen["Id_pedido"],
            almacen["Código_pieza"]
        )
        for almacen in stock
    ])

    conexion.commit()
    conexion.close()

# Comprobamos que todo se haya insertado correctamente 
def comprobar_insercion():
    conexion = sqlite3.connect("data/shoppy.db")
    cursor = conexion.cursor()

    tablas = {
        "Proveedor": 30,
        "Categoría": 6,
        "Pieza": 100,
        "Producto": 20,
        "Mis_pedidos": 30,
        "Stock": 3000
    }

    for tabla, cantidad_esperada in tablas.items():
        cursor.execute(f"SELECT COUNT(*) FROM [{tabla}]")
        resultado = cursor.fetchone()

        if resultado[0] == cantidad_esperada:
            print(f"{tabla}: cantidad correcta")    
        else:
            print(f"{tabla}: ERROR en la cantidad de registros")

    conexion.close()
    

# Creamos una instancia de Faker configurandolo en la region española, dejamos una semilla fija
# para poder repodrucir los resultados.
fake = Faker("es_ES")
fake.seed_instance(42)

# Fijamos la semilla del modulo 'random' para reproducir las selecciones aleatorias.
random.seed(42)


# Como usaremos provincia y ciudad al usar faker generaba nombres random y fictcios, pero
# me costaba hacerle una referencia por ende obte por crear un diccionario donde obtendria
# de ahi las claves como Provincia y su valor como Ciudad.
ubicaciones = {
    "Valencia": ["Valencia", "Gandía", "Paterna"],
    "Alicante": ["Alicante", "Elche", "Benidorm"],
    "Madrid": ["Madrid", "Getafe", "Alcalá de Henares"],
    "Sevilla": ["Sevilla", "Dos Hermanas", "Carmona"],
    "Málaga": ["Málaga", "Marbella", "Antequera"],
    "Granada": ["Granada", "Motril", "Loja"],
    "A Coruña": ["A Coruña", "Santiago de Compostela", "Ferrol"],
    "Pontevedra": ["Vigo", "Pontevedra", "Vilagarcía"],
    "Barcelona": ["Barcelona", "Terrassa", "Sabadell"],
    "Bizkaia": ["Bilbao", "Barakaldo", "Getxo"]
}


def generar_proveedores():
    proveedores = []

    for i in range(30):
        provincia = random.choice(list(ubicaciones.keys()))
        ciudad = random.choice(ubicaciones[provincia])

        proveedor = {
            "Id_proveedor": i + 1,
            "Nombre": fake.unique.company(),
            "Dirección": fake.unique.address(),
            "Ciudad": ciudad,
            "Provincia": provincia
        }
        proveedores.append(proveedor)

    return proveedores



# Habia probado con faker generar nombres randoms pero dado a que me daba una inconsistencia de
# esto no es un nombre de alguna pieza decidi aplicar la misma idea que el apartado proveedores
# pero generando una lista.
nombres_piezas = [
    "Resistencia",
    "Condensador",
    "Transistor",
    "Diodo LED",
    "Microcontrolador",
    "Sensor de temperatura",
    "Circuito integrado",
    "Conector USB",
    "Bobina",
    "Fusible",
    "Potenciómetro",
    "Relé"
]

def generar_piezas():
    lista_piezas = []

    for i in range(100):
        piezas = {
            "Código_pieza": i +1,
            "Nombre": random.choice(nombres_piezas),
            "Precio": fake.pyfloat(min_value=5, max_value=100, right_digits=2)
        }
        lista_piezas.append(piezas)

    return lista_piezas


# Hasta aca 
nombres_categoria = [
    "Componentes pasivos",
    "Semiconductores",
    "Conectores",
    "Sensores",
    "Microcontroladores",
    "Componentes electromecánicos"
]

def generar_categorias():
    lista_categorias = []

    for i, nombre in enumerate(nombres_categoria, start=1):
        categorias = {
            "Código_categoria": i,
            "Nombre": nombre
        }
        lista_categorias.append(categorias)

    return lista_categorias


colores = [
    "Negro",
    "Blanco",
    "Rojo",
    "Azul",
    "Verde",
    "Amarillo",
    "Gris"
]

# Dado que faker no puede generar nombres de productos electronicos decidi
# reutiliar la lista anterior de 'nombres_categorias' para crear un diccionario
# y asi poder acceder a ella 
productos_por_categoria = {
    "Componentes pasivos": [
        "Resistencia 220 Ohm",
        "Condensador cerámico",
        "Potenciómetro 10K"
    ],
    "Semiconductores": [
        "Transistor NPN",
        "Diodo LED rojo",
        "Circuito integrado"
    ],
    "Conectores": [
        "Conector USB-C",
        "Conector HDMI",
        "Conector RJ45"
    ],
    "Sensores": [
        "Sensor de temperatura",
        "Sensor ultrasónico",
        "Sensor de humedad",
        "Sensor de procimidad",
        "Sensor de presión"
    ],
    "Microcontroladores": [
        "Arduino Uno",
        "ESP32",
        "Raspberry Pi Pico"
    ],
    "Componentes electromecánicos": [
        "Relé de 5V",
        "Motor paso a paso",
        "Ventilador de 12V"
    ]
}


def generar_productos(categorias):
    productos = []
    productos_utilizados = set()


    for i in range(20):
        categorias_disponibles = []

        for categoria in categorias:
            for nombre in productos_por_categoria[categoria["Nombre"]]:
                if nombre not in productos_utilizados:
                    categorias_disponibles.append(categoria)
                    break

        categoria = random.choice(categorias_disponibles)
        producto_disponibles = [nombre for nombre in productos_por_categoria[categoria["Nombre"]] if nombre not in productos_utilizados]
        producto_categ = random.choice(producto_disponibles)

        producto = {
            "Id_producto": i + 1,
            "Nombre": producto_categ,
            "Color": random.choice(colores),
            "Código_categoria": categoria["Código_categoria"]
        }
        productos.append(producto)
        productos_utilizados.add(producto_categ)

    return productos


def generar_pedidos(productos, proveedores):
    pedidos = []

    for i in range(30):
        producto = random.choice(productos)
        proveedor = random.choice(proveedores)

        pedido = {
            "Id_pedido": i + 1,
            "Fecha": fake.date_between(start_date="-2y", end_date="today").isoformat(), # Dado que el esquema de SQL fecha esta en formato TEXT 'isoformat' convierte la fecha en texto
            "Id_producto": producto["Id_producto"],
            "Cantidad": random.randint(1,50),
            "Id_proveedor": proveedor["Id_proveedor"]
        }
        pedidos.append(pedido)

    return pedidos


def generar_stock(pedidos, piezas):
    stock =[]

    for pedido in pedidos:
        for pieza in piezas:

            almacen = {
                "Id_pedido": pedido["Id_pedido"],
                "Código_pieza": pieza["Código_pieza"]
            }

            stock.append(almacen)

    return stock


def validar_referencias(proveedores, categorias, productos, pedidos, piezas, stock):

    ids_proveedores = set()
    ids_pedidos = set()
    ids_piezas = set()
    ids_categorias = set()
    ids_productos = set()
    nombres_proveedores = set()
    direcciones_proveedores = set()
    nombres_categoria = set()
    nombres_productos = set()
    datos_validos = True

    for pedido in pedidos:
        ids_pedidos.add(pedido["Id_pedido"])

    if len(pedidos) != len(ids_pedidos):
            print("Error: existen identificadores de pedidos duplicados")
            datos_validos = False


    for proveedor in proveedores:
        ids_proveedores.add(proveedor["Id_proveedor"])
        nombres_proveedores.add(proveedor["Nombre"])
        direcciones_proveedores.add(proveedor["Dirección"])

    if len(proveedores) != len(ids_proveedores):
        print("Error: existen identificadores de proveedores duplicados")
        datos_validos = False

    if len(proveedores) != len(nombres_proveedores):
        print("Error: existen nombres de proveedores duplicados")
        datos_validos = False

    if len(proveedores) != len(direcciones_proveedores):
        print("Error: eixten direcciones de proveedores duplicados")
        datos_validos = False


    for pieza in piezas:
        ids_piezas.add(pieza["Código_pieza"])

    if len(piezas) != len(ids_piezas):
        print("Error: existen identificadores de piezas duplicados")
        datos_validos = False


    for categoria in categorias:
        ids_categorias.add(categoria["Código_categoria"])
        nombres_categoria.add(categoria["Nombre"])

    if len(categorias) != len(ids_categorias):
        print("Error: existen identificadores de categorías duplicados")
        datos_validos = False

    if len(categorias) != len(nombres_categoria):
        print("Error: existen nombres de categorias duplicados")
        datos_validos = False


    for producto in productos:
        ids_productos.add(producto["Id_producto"])
        nombres_productos.add(producto["Nombre"])

        if producto["Código_categoria"] not in ids_categorias:
            print("Error: categoría inexistente en Producto")
            datos_validos = False

    if len(productos) != len(ids_productos):
        print("Error: identificadores de productos duplicados")
        datos_validos = False

    if len(productos) != len(nombres_productos):
        print("Error: nombres de productos duplicados")
        datos_validos = False



    for pedido in pedidos:

        if pedido["Id_proveedor"] not in ids_proveedores:
            print("Error: proveedor inexistente")
            datos_validos = False

        if pedido["Cantidad"] <= 0:
            print("Error: cantidad de stock incorrecta")
            datos_validos = False

        if pedido["Id_producto"] not in ids_productos:
            print("Error: producto inexistente en Pedido")
            datos_validos = False

    for registro in stock: 

        if registro["Id_pedido"] not in ids_pedidos: # Comprueba que el pedido existe
            print("Error: pedido inexistente en Stock")
            datos_validos = False

        if registro["Código_pieza"] not in ids_piezas: # Comprueba que la pieza existe
            print("Error: pieza inexistente en Stock")
            datos_validos = False


# Comprobamos que todos los valores creados coinciden con el enunciado, no siendo mas ni menos
    if len(proveedores) != 30:
        print("Error: cantidad incorrecta de proveedores")
        datos_validos = False

    if len(categorias) != 6:
        print("Error: cantidad incorrecta de categorias")
        datos_validos = False

    if len(productos) != 20:
        print("Error: cantidad incorrecta de productos")
        datos_validos = False

    if len(piezas) != 100:
        print("Error: cantidad incorrecta de piezas")
        datos_validos = False

    if len(pedidos) != 30:
        print("Error: cantidad incorrecta de pedidos")
        datos_validos = False

    if len(stock) != 3000:
        print("Error: cantidad incorrecta de stock")
        datos_validos = False
    
    return datos_validos



lista_proveedores = generar_proveedores()
lista_categorias = generar_categorias()
lista_productos = generar_productos(lista_categorias)
lista_piezas = generar_piezas()
lista_pedidos = generar_pedidos(lista_productos, lista_proveedores)
lista_stock = generar_stock(lista_pedidos, lista_piezas)

datos_validos = validar_referencias(
    lista_proveedores,
    lista_categorias,
    lista_productos,
    lista_pedidos,
    lista_piezas,
    lista_stock
)

if datos_validos:
    print("Todas las referencias son correctas")
    crear_base_datos()
    insertar_datos(lista_proveedores, lista_categorias, lista_piezas, lista_productos, lista_pedidos, lista_stock)
    comprobar_insercion()
    
else:
    print("Se encontraron errores en las referencias")