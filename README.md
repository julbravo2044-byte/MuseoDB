# MuseoDB â€” proyecto integral: implementaciÃ³n candidata

Fuente: https://github.com/metmuseum/openaccess/blob/master/MetObjects.csv . Autor: Metropolitan Museum of Art. CatÃ¡logo pÃºblico de obras, atribuciones, procedencia y temas; permite investigar representaciÃ³n cultural y acceso abierto. La frecuencia exacta de actualizaciÃ³n y la estructura interna del sistema de origen quedan por confirmar. El CSV se distribuye plano; no fue desnormalizado por el equipo. La aceptaciÃ³n de la procedencia por el profesor sigue pendiente.

## VerificaciÃ³n del archivo recibido
503480 registros CSV, 54 columnas, cero filas con longitud incorrecta, cero Object ID duplicados, 26323 obras con separadores mÃºltiples tanto en nombres de artistas como en etiquetas. 19 departamentos. VerificaciÃ³n de lectura con Python Ãºnicamente, sin modificar datos; las transformaciones del proyecto se realizan con SQL. PostgreSQL no disponible en el entorno de generaciÃ³n: scripts aÃºn no ejecutados.

## EjecuciÃ³n preliminar
Crear una base vacÃ­a `museodb` en PostgreSQL 17. Copiar el archivo recibido sin cambios a `data/MetObjects.csv` (crear carpeta data). Desde la raÃ­z ejecutar:

```sh
psql -d museodb -v ON_ERROR_STOP=1 -f sql/01_staging.sql
psql -d museodb -v ON_ERROR_STOP=1 -f sql/02_cleaning.sql
psql -d museodb -v ON_ERROR_STOP=1 -f sql/03_eda.sql
```

01 importa todos los campos como texto, 02 convierte espacios exteriores y cadenas vacÃ­as a NULL en una vista sin alterar el original, 03 diagnostica unicidad, nulos, distribuciones, rangos e inconsistencias. Ejecutar en una base nueva; no son scripts de reinicio.

## Estrategia y Ã©tica
Comparar cobertura por departamento, cultura y Ã©poca, distinguiendo dominio pÃºblico de disponibilidad de imÃ¡genes. El catÃ¡logo refleja decisiones de adquisiciÃ³n y clasificaciÃ³n, no la producciÃ³n artÃ­stica mundial. Los nulos no significan ausencia histÃ³rica. No inferir gÃ©nero o nacionalidad a partir de nombres. Conservar atribuciones inciertas y fechas aproximadas.

## DiseÃ±o preliminar
Obra, departamento, clasificaciÃ³n, cultura, perfil de artista, etiqueta y asociaciones. No usar Constituent ID como identificador individual sin validar: el registro 35 tiene dos artistas y un solo valor de Constituent ID. Separar listas por posiciÃ³n solo cuando su alineaciÃ³n estÃ© comprobada. Las listas de artistas y etiquetas son independientes por semÃ¡ntica propuesta, no por mera coexistencia. La demostraciÃ³n formal y migraciÃ³n definitiva quedan pendientes del diagnÃ³stico SQL.

## Estado
Entrega parcial: staging y EDA generados, no ejecutados en PostgreSQL. Pendientes: diccionario semÃ¡ntico completo, normalizaciÃ³n definitiva, migraciÃ³n, consultas avanzadas, API, pruebas, presentaciÃ³n y organizaciÃ³n GitHub.

## EjecuciÃ³n Docker (Windows PowerShell)
Instalar Docker Desktop con WSL2. Copiar `.env.example` a `.env` y cambiar contraseÃ±a. Copiar el dataset a `data/MetObjects.csv`. Ejecutar `docker compose up -d --build`, esperar que db estÃ© healthy y ejecutar `./run.ps1` desde PowerShell. En Linux usar `sh run.sh`. Solo ejecutar sobre base nueva. Los resultados se guardan en results. Abrir http://localhost:8000/docs. Para probar: `pip install -r requirements.txt` y `pytest tests`. Para reiniciar desde cero, `docker compose down -v` elimina todos los datos: usar Ãºnicamente si se desea reconstruir.

## DiseÃ±o y consultas
Ver docs/normalization.md y diagrams/er.mmd. 04 crea catÃ¡logos, obras, perfiles y asociaciones; 05 migra por SQL; 06 calcula participaciÃ³n, dominio pÃºblico, ranking cultural, dÃ©cadas y diversidad temÃ¡tica; 07 compara cardinalidades y proyecciones. Los resultados de SQL no estÃ¡n disponibles aÃºn; no se presentan cifras inventadas.

## API
GET /tables enumera recursos y campos. GET/POST /tables/{table}; GET/PATCH/DELETE /tables/{table}/{key}. Claves compuestas se expresan como `object_id,position`. Ejemplo POST /tables/department con JSON `{"name":"Departamento de prueba"}`. API local sin autenticaciÃ³n: no publicar en Internet.

## ColaboraciÃ³n
Crear organizaciÃ³n GitHub, invitar al profesor y compaÃ±eros, crear repositorio y subir archivos excepto dataset y secretos. Integrantes y URL pendientes.

## Estado actualizado
ImplementaciÃ³n candidata generada; prevalece sobre el estado de entrega 1 anterior. No se ha ejecutado PostgreSQL ni Docker en este entorno.

## Integrantes del equipo

- Santiago LimÃ³n - 224774
- JuliÃ¡n IsaÃ­ Rosas MelÃ©ndez - 222954

## InformaciÃ³n acadÃ©mica

- InstituciÃ³n: ITAM
- Materia: Bases de Datos Relacionales
- Profesor: Marco Augusto VÃ¡squez BeltrÃ¡n

