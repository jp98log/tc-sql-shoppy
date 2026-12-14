# AI_LOG · Team Challenge SQL

Este registro describe cómo se ha usado la IA en el proyecto. Cada responsable debe
completar y verificar su propia sección. No se deben incluir datos personales,
credenciales, tokens ni información privada del proyecto.

**Grupo:** Grupo 5
**Herramienta observada en este registro:** asistente de IA de gemini

## Resumen por parte

Niveles: **0** sin IA · **1** consulta puntual, el trabajo es nuestro · **2** la
IA escribe partes y las adaptamos · **3** casi todo lo escribe la IA.

| Parte | Responsable | Nivel de IA (0-3) | Nº de prompts | ¿Podríais repetirlo sin IA? |
|---|---|---:|---|---|
| I · Murder Mystery | Scrum Master (Javier) | 1 | 1; Se utilizó para mejorar la redacción de las respuestas y el entendimiento del ejercicio| Si |
| II · Diseño del modelo | Dev 1 (Micaela) | 1 | 2; Se utilizó para verificar si las uniones de cada columna reflejaba la relación que quise y para resolución de conflicto al ejecutar la creación de bd | Si |
| II · Esquema SQL | Dev 1 (Micaela) | 1 | 1; Se utilizó para verificación de corrección. | Si |
| II · Datos sintéticos y tests | Dev 2 (Samuel) | 2 | 2; Se utilizo para hacer pruebas de calidad y errores encontrados, mas ducomentacion | Si |
| III · BigQuery | Dev 3 (Anisia) | Pendiente de confirmar | Pendiente de confirmar | Pendiente de confirmar |
| README y documentación | Scrum Master (Javier) | 1 | 1; para mejorar el formato en md | Si |

Cada integrante tiene que añadir los usos que haya hecho de otras herramientas o conversaciones antes de dar el registro por definitivo.

## Parte I · SQL Murder Mystery

### Prompt 1 · Escribir las conclusiones

- **Objetivo:** resumir quién cometió el asesinato, quién estuvo detrás y las
  pistas que llevan a esas conclusiones.
- **Prompt:** «Con las consultas que he hecho en la celda 86 haz que las conclusiones cumplan los puntos que se piden en el ejercicio».
- **Respuesta relevante:** se preparó un borrador de conclusiones con los
  testigos, la matrícula y el gimnasio, y la declaración de Jeremy.
- **Cambios:** contrastar el borrador con los resultados y mantenerlo solo si
  representa fielmente las pistas del notebook.
- **Comprobación:** comprobar los dos nombres mediante `comprobar()` y revisar
  los resultados de las consultas que identifican a Jeremy Bowers y Miranda
  Priestly.
- **Decisión propia:** la interpretación final y la selección de las pistas
  corresponden al equipo.

## README y documentación

Cuando la PR esté mergeada, actualiza tu rama de documentación con lo último de
  `main` y termina el issue del README y el registro de IA. Mantén ese trabajo en
  una rama aparte; no lo añadas a la PR del Murder Mystery si pertenece al issue
  de documentación.

  En el `README.md`, añade instrucciones de instalación y reproducción,
  integrantes, estructura y datos de BigQuery cuando el proyecto esté
  configurado. En `AI_LOG.md`, registra de forma fiel cómo se usó IA en la
  investigación y en la documentación: prompts relevantes, qué aprovechasteis,
  qué modificasteis y cómo lo verificasteis. No inventes el número de prompts ni
  el nivel de ayuda; basadlo en vuestro uso real.»

### Prompt 1 · Dar formato a los md

- **Objetivo:** Se pidió ayuda para mejorar resultados proporcionados en Markdown.
- **Prompt:** «"Mejora el formato de los ficheros que te adjunto para que contengan un formato md ideoneo"»
- **Respuesta relevante:** se dió formato correcto al md.
- **Cambios:** completar nombres, estado real de BigQuery y los usos de IA de
  todos los integrantes; revisar que las instrucciones coincidan con el proyecto
  cuando las otras partes se integren.
- **Comprobación:** - **Comprobación:** verificar rutas y dependencias contra `pyproject.toml`,
  `uv.lock` y la estructura del repositorio; probar los comandos cuando los
  ficheros de las Partes II y III estén integrados.
- **Decisión propia:** no se inventaron datos, unicamente se dió el formato correcto.


### Prompt 1 y 2 . Diseño del modelo

- **Objetivo:** Verificar como mostrar reflejado en las líneas que unen las columnas, la relación entre ellas.
- **Prompt:** Muéstrame y explica qué símbolos se usan en los extremos de las líneas para plasmar en un esquema las reaciones entre las columnas.
- **Respuesta relevante:** imagen que explicaba una línea vertical para uno, un círculo para 0, tres líneas para múltiple...
- **Cambios:** Se obtubo la herramienta para ejecutarlo.
- **Comprobación:** El otro prompt se utilizó con la captura del error pidiendo una explicación de porqué sucedía.
- **Decisión propia:** decisión propia.

### Prompt 1 . Esquema SQL

- **Objetivo:** Verificar si el código estaba bien o si rompería algo.
- **Prompt:** Corrige el código (se pega lo realizado) y verifica si romperá algo si lo inserto tal cual en el trabajo.
- **Respuesta relevante:** Muestra la fata de una "," y el ";" del final. Propone un cambio (que lo ignoré)
- **Cambios:** Se colocan los signos.
- **Comprobación:** 
- **Decisión propia:** decisión propia.



### Parte II - Datos Sintéticos y tests · Prompt 1

- **Objetivo:** Entender la capacidad de Faker que datos podia generar y cuales no, como podia usarlo.
- **Prompt:** Dame una guia de la libreria Faker, ya que estoy haciendo un generador de datos con los siguientes requisitos (cantidad de proveedores, stock, productos, etc).
- **Respuesta relevante:** Me adjunto una guia de las funciones de Faker y sus capacidades, tambien me recomendo ciertas formas de generar el codigo y le pedi ademas una forma de no crear varias bases de datos mientras hacia pruebas (cosa que suelo ir probando todo el tiempo).
- **Cambios:** Varias veces me sugeria hacer varios codigos o funciones por separado cuando las podia agrupar o simplificar.
- **Comprobación:** cómo verificasteis que funcionaba: test de calidad
- **Decisión propia:** Use el codigo para eliminar la base si ya existia para no estarla creando cada vez que hacia una prueba, agrupe varias funciones para tratar de hacerlo mas legible.


### Parte II - Datos Sintéticos y tests · Prompt 2

- **Objetivo:** La generacion de pruebas de calidad.
- **Prompt:** Tengo que realizar unas pruebas de calidad sobre el programa de generador de datos teniendo en cuenta las limitaciones de que solo debe existir (tal cantidad de proveedores, stock, productos, etc).
- **Respuesta relevante:** Me comento de realizar un archivo .py ademas del .sql para correr ahi todos los procesos e ir filtrando y ver los errores que podia conseguir, use el codigo completo del .py para correr las pruebas.
- **Cambios:** Aca tuve muchos problemas con las tildes en los nombres de las tablas y columnas, esto fue uno de mis mayores problemas ya que me demoro bastante, tambien use un cambio que me sugirio en el Test 14 ya que me devolvia todos los productos cuando en verdad queria saber que no hubiera se hubiera generado vacio
- **Comprobación:** cómo verificasteis que funcionaba: test de calidad
- **Decisión propia:** Use la recomendacion de cambiar la consulta del Test 14

## Parte III

## Herramienta utilizada
ChatGPT.

## Uso de la IA
Se ha utilizado ChatGPT como herramienta de apoyo puntual durante el desarrollo de la Parte III (BigQuery), principalmente para:
- Resolver dudas sobre la adaptación de consultas SQL de SQLite a BigQuery.
- Consultar aspectos de sintaxis y compatibilidad entre ambos sistemas.
- Contrastar posibles enfoques para la organización de los archivos SQL.
- Revisar consultas y detectar posibles errores o incompatibilidades.
- Apoyar la documentación del trabajo realizado.

## Trabajo desarrollado
El diseño, la organización y el desarrollo de los archivos del proyecto se han realizado de forma individual, utilizando la IA como apoyo para resolver dudas técnicas y contrastar algunas decisiones.

## Validaciones pendientes
- Confirmar el modelo definitivo de datos con el equipo.
- Verificar las relaciones entre pedidos, productos, piezas y proveedores.
- Ejecutar y validar las tablas, vistas y consultas en BigQuery.
- Comprobar los resultados y los costes de las consultas.

## Criterio de uso
La IA se ha utilizado como herramienta complementaria. Las propuestas recibidas se revisan y contrastan con el modelo de datos, los requisitos del proyecto y las decisiones propias antes de incorporarlas al trabajo.
