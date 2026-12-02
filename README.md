# MuseoDB — Sistema de información del Metropolitan Museum of Art

Proyecto final de Bases de Datos Relacionales del Instituto Tecnológico Autónomo de México (ITAM).

## Integrantes del equipo

- Santiago Limón — 224774
- Julián Isaí Rosas Meléndez — 222954

## Información académica

- **Institución:** ITAM
- **Materia:** Bases de Datos Relacionales
- **Profesor:** Marco Augusto Vásquez Beltrán
- **Fecha:** 2 de diciembre de 2026

## 1. Descripción del proyecto

MuseoDB es un sistema de información relacional desarrollado a partir del catálogo público de obras del Metropolitan Museum of Art. Su objetivo es transformar un conjunto de datos de gran volumen en una base de datos estructurada, normalizada, consultable y administrable.

El proyecto integra PostgreSQL, FastAPI, Docker y una interfaz web que permite explorar obras, visualizar estadísticas y administrar los registros de la base de datos.

## 2. Fuente de datos

- **Autor:** Metropolitan Museum of Art.
- **Dataset:** MetObjects.csv.
- **Fuente:** https://github.com/metmuseum/openaccess/blob/master/MetObjects.csv
- **Acceso:** Público.
- **Licencia de los metadatos:** CC0.
- **Registros originales:** 503,480.
- **Atributos originales:** 54.
- **Departamentos:** 19.

El catálogo contiene información sobre obras, artistas, atribuciones, procedencia, clasificación, culturas y etiquetas temáticas.

El archivo se distribuye en formato CSV plano y no fue desnormalizado por el equipo. La estructura interna del sistema de origen y la frecuencia exacta de actualización no se han confirmado.

## 3. Verificación del archivo original

Durante la revisión inicial se identificaron:

- 503,480 registros.
- 54 columnas.
- Cero filas con una cantidad incorrecta de atributos.
- Cero identificadores Object ID duplicados.
- 26,323 obras con múltiples valores tanto en nombres de artistas como en etiquetas.

Python se utilizó únicamente para verificar la lectura y estructura del archivo original. Los procesos de limpieza, transformación, normalización y migración se realizaron mediante SQL.

## 4. Tecnologías utilizadas

- PostgreSQL 17.
- SQL.
- Python.
- FastAPI.
- Docker y Docker Compose.
- HTML, CSS y JavaScript.
- Swagger UI.
- DBeaver.
- Git y GitHub.

## 5. Diseño y normalización

El modelo relacional se compone de 12 tablas:

| Tabla | Cantidad de registros |
|---|---:|
| artwork | 503,480 |
| department | 19 |
| classification | 1,350 |
| culture | 7,646 |
| repository | 1 |
| object_name | 28,904 |
| artist_credit | 91,718 |
| geography | 9,727 |
| tag | 1,147 |
| artwork_artist_credit | 479,352 |
| artwork_geography | 101,972 |
| artwork_tag | 411,361 |

El diseño considera las dependencias funcionales y multivaluadas para alcanzar la cuarta forma normal (4FN), bajo los supuestos de atomicidad e independencia documentados en el modelo.

Las relaciones de muchos a muchos se representan mediante tablas asociativas, evitando generar combinaciones innecesarias entre artistas, ubicaciones geográficas y etiquetas.

El análisis formal de normalización se encuentra en `docs/normalization.md` y el diagrama entidad-relación en `diagrams/er.mmd`.

## 6. Limpieza y transformación de datos

El procesamiento se realizó mediante los siguientes scripts SQL:

| Script | Función |
|---|---|
| 01_staging.sql | Importación del archivo original. |
| 02_cleaning.sql | Limpieza de espacios y tratamiento de valores vacíos. |
| 03_eda.sql | Análisis exploratorio de datos. |
| 04_schema.sql | Creación del esquema relacional. |
| 05_migration.sql | Migración de datos al modelo normalizado. |
| 06_advanced.sql | Consultas avanzadas y análisis estadístico. |
| 07_integrity.sql | Verificación de integridad y cardinalidades. |
| 08_audit.sql | Auditoría de los datos migrados. |

Los resultados de las ejecuciones se encuentran en la carpeta `results`.

## 7. Consultas avanzadas

El proyecto incorpora consultas SQL que permiten analizar:

- Cantidad de obras por departamento.
- Porcentaje de obras marcadas como dominio público.
- Ranking de culturas por departamento.
- Distribución de adquisiciones por década.
- Frecuencia de etiquetas temáticas.
- Diversidad de atribuciones artísticas.

Para realizar estos análisis se utilizan operaciones como JOIN, GROUP BY, COUNT, AVG, HAVING, subconsultas y funciones de ventana como RANK y DENSE_RANK.

## 8. API REST

La API fue desarrollada con FastAPI y permite realizar operaciones CRUD sobre las 12 tablas del modelo relacional.

| Método | Endpoint | Función |
|---|---|---|
| GET | /health | Verificar el estado del servicio. |
| GET | /tables | Consultar las tablas disponibles. |
| GET | /tables/{table} | Listar registros. |
| POST | /tables/{table} | Crear un registro. |
| GET | /tables/{table}/{key} | Consultar un registro específico. |
| PATCH | /tables/{table}/{key} | Actualizar un registro. |
| DELETE | /tables/{table}/{key} | Eliminar un registro. |

Las claves compuestas se expresan mediante el formato `object_id,position`.

La documentación interactiva de la API se encuentra disponible en:

http://localhost:8000/docs

La API está diseñada para un entorno local de demostración y no cuenta con autenticación para su publicación en Internet.

## 9. Interfaz web

MuseoDB cuenta con una interfaz web accesible desde:

http://localhost:8000/

La interfaz incorpora tres secciones principales:

### Estadísticas

Permite visualizar información estadística sobre las obras y los departamentos del museo.

### Administrar tablas

Permite consultar, crear, actualizar y eliminar registros mediante una interfaz gráfica que utiliza los servicios de FastAPI.

### Explorar museo

Permite buscar obras y consultar información relacionada con sus características, artistas y etiquetas.

## 10. Instalación y ejecución

### Requisitos

- Docker Desktop.
- WSL2 en Windows.
- Git.
- Archivo original MetObjects.csv.

### Procedimiento

1. Clonar el repositorio.
2. Copiar `.env.example` a `.env`.
3. Configurar la contraseña de PostgreSQL.
4. Colocar el dataset original en `data/MetObjects.csv`.
5. Ejecutar `docker compose up -d --build`.
6. Esperar a que el contenedor de PostgreSQL esté disponible.
7. Ejecutar `.\run.ps1` desde PowerShell para realizar la carga inicial.

En Linux se puede utilizar `sh run.sh`.

La carga inicial debe realizarse sobre una base de datos nueva.

Para consultar el estado de los contenedores, ejecutar `docker compose ps`.

Para actualizar únicamente la API y la interfaz web, ejecutar `docker compose up -d --build --no-deps api`.

**Advertencia:** el comando `docker compose down -v` elimina los volúmenes y los datos almacenados. Solo debe utilizarse cuando se desea reconstruir completamente la base de datos.

## 11. Pruebas y auditoría

Se realizaron pruebas de conexión, migración, integridad y operaciones CRUD sobre las 12 tablas del modelo.

Los resultados de la auditoría fueron:

| Indicador | Resultado |
|---|---:|
| Identificadores no conservados | 0 |
| URL distintas | 0 |
| Indicadores inválidos | 0 |
| Fechas invertidas detectadas | 142 |

Las fechas invertidas se conservaron como inconsistencias identificadas en los datos, evitando modificar información histórica sin una justificación documental.

Los resultados de la auditoría se encuentran en `results/09_audit.txt`.

## 12. Estrategia y consideraciones éticas

MuseoDB permite analizar la representación cultural, la distribución histórica de las obras y el acceso abierto al patrimonio artístico.

Sin embargo, el catálogo refleja las decisiones de adquisición y clasificación del museo, por lo que no representa la totalidad de la producción artística mundial.

Los valores nulos no deben interpretarse como ausencia histórica. Asimismo, no se debe inferir el género o la nacionalidad de los artistas a partir de sus nombres.

El proyecto conserva las atribuciones inciertas y las fechas aproximadas presentes en la fuente original.

## 13. Estado del proyecto

- Dataset original verificado.
- Limpieza y transformación mediante SQL realizadas.
- Modelo relacional implementado.
- Migración de 503,480 obras completada.
- Consultas avanzadas ejecutadas.
- PostgreSQL y Docker operativos.
- API REST implementada.
- Pruebas CRUD realizadas sobre las 12 tablas.
- Auditoría de datos ejecutada.
- Interfaz web implementada.
- Repositorio actualizado mediante Git.

## 14. Conclusiones

MuseoDB demuestra cómo un conjunto de datos de gran volumen puede convertirse en un sistema de información relacional mediante técnicas de limpieza, normalización, análisis y desarrollo de servicios.

La integración de PostgreSQL, FastAPI y una interfaz web permite aprovechar los datos del Metropolitan Museum of Art para realizar consultas, administrar información y generar estadísticas, manteniendo la integridad y trazabilidad de los datos originales.
