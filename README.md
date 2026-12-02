# MuseoDB — proyecto integral: implementación candidata

Fuente: https://github.com/metmuseum/openaccess/blob/master/MetObjects.csv . Autor: Metropolitan Museum of Art. Catálogo público de obras, atribuciones, procedencia y temas; permite investigar representación cultural y acceso abierto. La frecuencia exacta de actualización y la estructura interna del sistema de origen quedan por confirmar. El CSV se distribuye plano; no fue desnormalizado por el equipo. La aceptación de la procedencia por el profesor sigue pendiente.

## Verificación del archivo recibido
503480 registros CSV, 54 columnas, cero filas con longitud incorrecta, cero Object ID duplicados, 26323 obras con separadores múltiples tanto en nombres de artistas como en etiquetas. 19 departamentos. Verificación de lectura con Python únicamente, sin modificar datos; las transformaciones del proyecto se realizan con SQL. PostgreSQL no disponible en el entorno de generación: scripts aún no ejecutados.

## Ejecución preliminar
Crear una base vacía `museodb` en PostgreSQL 17. Copiar el archivo recibido sin cambios a `data/MetObjects.csv` (crear carpeta data). Desde la raíz ejecutar:

```sh
psql -d museodb -v ON_ERROR_STOP=1 -f sql/01_staging.sql
psql -d museodb -v ON_ERROR_STOP=1 -f sql/02_cleaning.sql
psql -d museodb -v ON_ERROR_STOP=1 -f sql/03_eda.sql
```

01 importa todos los campos como texto, 02 convierte espacios exteriores y cadenas vacías a NULL en una vista sin alterar el original, 03 diagnostica unicidad, nulos, distribuciones, rangos e inconsistencias. Ejecutar en una base nueva; no son scripts de reinicio.

## Estrategia y ética
Comparar cobertura por departamento, cultura y época, distinguiendo dominio público de disponibilidad de imágenes. El catálogo refleja decisiones de adquisición y clasificación, no la producción artística mundial. Los nulos no significan ausencia histórica. No inferir género o nacionalidad a partir de nombres. Conservar atribuciones inciertas y fechas aproximadas.

## Diseño preliminar
Obra, departamento, clasificación, cultura, perfil de artista, etiqueta y asociaciones. No usar Constituent ID como identificador individual sin validar: el registro 35 tiene dos artistas y un solo valor de Constituent ID. Separar listas por posición solo cuando su alineación esté comprobada. Las listas de artistas y etiquetas son independientes por semántica propuesta, no por mera coexistencia. La demostración formal y migración definitiva quedan pendientes del diagnóstico SQL.

## Estado
Entrega parcial: staging y EDA generados, no ejecutados en PostgreSQL. Pendientes: diccionario semántico completo, normalización definitiva, migración, consultas avanzadas, API, pruebas, presentación y organización GitHub.

## Ejecución Docker (Windows PowerShell)
Instalar Docker Desktop con WSL2. Copiar `.env.example` a `.env` y cambiar contraseña. Copiar el dataset a `data/MetObjects.csv`. Ejecutar `docker compose up -d --build`, esperar que db esté healthy y ejecutar `./run.ps1` desde PowerShell. En Linux usar `sh run.sh`. Solo ejecutar sobre base nueva. Los resultados se guardan en results. Abrir http://localhost:8000/docs. Para probar: `pip install -r requirements.txt` y `pytest tests`. Para reiniciar desde cero, `docker compose down -v` elimina todos los datos: usar únicamente si se desea reconstruir.

## Diseño y consultas
Ver docs/normalization.md y diagrams/er.mmd. 04 crea catálogos, obras, perfiles y asociaciones; 05 migra por SQL; 06 calcula participación, dominio público, ranking cultural, décadas y diversidad temática; 07 compara cardinalidades y proyecciones. Los resultados de SQL no están disponibles aún; no se presentan cifras inventadas.

## API
GET /tables enumera recursos y campos. GET/POST /tables/{table}; GET/PATCH/DELETE /tables/{table}/{key}. Claves compuestas se expresan como `object_id,position`. Ejemplo POST /tables/department con JSON `{"name":"Departamento de prueba"}`. API local sin autenticación: no publicar en Internet.

## Colaboración
Crear organización GitHub, invitar al profesor y compañeros, crear repositorio y subir archivos excepto dataset y secretos. Integrantes y URL pendientes.

## Estado actualizado
Implementación candidata generada; prevalece sobre el estado de entrega 1 anterior. No se ha ejecutado PostgreSQL ni Docker en este entorno.

## Integrantes del equipo

- Santiago Limón - 2224774
- Julián Isaí Rosas Meléndez - 222954

## Información académica

- Institución: ITAM
- Materia: Bases de Datos Relacionales
- Profesor: Marco Augusto Vásquez Beltrán
