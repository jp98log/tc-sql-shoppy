# Team Challenge SQL · Shoppy

Proyecto del **grupo 7** para el Sprint 6. El reto reúne una investigación SQL
con la base *SQL Murder Mystery* y el diseño de una base de datos de suministros
para Shoppy, que después se carga y analiza en BigQuery.

> **Estado del proyecto:**
> El modelo de BigQuery se está desarrollando. Falta completar

## Equipo

| Integrante | Responsabilidad |
|---|---|
| **Javier** | Scrum Master · Parte I, coordinación y documentación |
| **Micaela** | Dev 1 · modelo y esquema SQLite |
| **Samuel** | Dev 2 · datos sintéticos y tests |
| **Anisia** | Dev 3 · BigQuery |


## Contenido

- `01_Murder_Mystery.ipynb`: investigación del caso mediante SQL.
- `data/sql-murder-mystery.db`: base SQLite utilizada en la Parte I.
- `img/`: banner y diagrama del modelo de datos del caso.
- `02_Modelo_Shoppy.ipynb`: diseño y construcción de la base de suministros de
  Shoppy. Se incorporará al repositorio cuando se integre el trabajo de la Parte II.
- `03_Shoppy_BigQuery.ipynb`: carga y análisis en BigQuery. Se incorporará al
  repositorio cuando se integre el trabajo de la Parte III.
- `sql/`: esquemas, tests, vistas y consultas SQL.
- `generar_datos.py`: generación reproducible de datos sintéticos para Shoppy.
- `docs/`: documentación y diagrama del modelo Shoppy.
- `AI_LOG.md`: registro del uso de herramientas de IA.

## Requisitos

- Git.
- [uv](https://docs.astral.sh/uv/).
- Python **3.15 o superior**, según el requisito declarado en `pyproject.toml`.
- VS Code con las extensiones Python y Jupyter, o un entorno equivalente para
  ejecutar notebooks.
- Para la Parte III: una cuenta de Google con acceso al proyecto compartido de
  BigQuery.

## Instalación

Clona el repositorio y sincroniza las dependencias definidas en `pyproject.toml`
y `uv.lock`:

```bash
git clone https://github.com/jp98log/tc-sql-shoppy.git
cd tc-sql-shoppy
uv sync
```

En VS Code, abre la carpeta del proyecto, abre el notebook y selecciona el kernel
del entorno virtual del proyecto (`.venv`).

## Ejecución de la Parte I

Abre `01_Murder_Mystery.ipynb` y ejecuta **Restart & Run All**. El notebook se
conecta a `data/sql-murder-mystery.db`; conserva la estructura de carpetas del
repositorio para que la ruta relativa funcione.

Las consultas están documentadas con la pregunta de investigación y la
interpretación de sus resultados. La función `comprobar()` valida los dos nombres
finales.

## Ejecución de las Partes II y III

Cuando se hayan integrado los archivos correspondientes:

1. Genera la base de Shoppy desde el esquema y los datos sintéticos:

   ```bash
   uv run python generar_datos.py
   ```

2. Abre `02_Modelo_Shoppy.ipynb` y ejecuta sus tests de calidad.
3. Configura el acceso al proyecto de BigQuery siguiendo las instrucciones de
   `03_Shoppy_BigQuery.ipynb`.
4. Ejecuta los SQL versionados en `sql/bigquery/` desde el notebook o desde la
   consola web de BigQuery.

No guardes credenciales, tokens ni claves de servicio en el repositorio.

## BigQuery

| Dato | Valor |
|---|---|
| ID del proyecto | Pendiente de configuración |
| Dataset | `shoppy` |
| Región | `EU` |
| Acceso del equipo | Pendiente de configuración |
| Acceso de revisión | Pendiente de configuración |

Actualizad esta sección cuando el proyecto compartido esté creado. El ID debe ser
el identificador del proyecto de Google Cloud, no su nombre visible. No incluyas
credenciales ni información privada.

## Flujo de colaboración

- Cada tarea se trabaja en su rama, no directamente sobre `main`.
- Los cambios se integran mediante Pull Request y revisión de otro integrante.
- Ejecuta **Restart & Run All** antes de solicitar revisión de un notebook.
- Mantén `AI_LOG.md` actualizado y registra también las comprobaciones realizadas.

## Uso de IA

El uso de IA se registra en [AI_LOG.md](./AI_LOG.md). Las consultas y el diseño
deben revisarse y verificarse con los datos y tests del proyecto.
