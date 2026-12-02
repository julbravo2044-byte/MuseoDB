## 1. MuseoDB
Catálogo del Metropolitan Museum of Art
Bases de Datos · ITAM
Explicar con el repositorio abierto; distinguir diseño de ejecución.

## 2. Problema y objetivo
Analizar diversidad cultural, adquisiciones y acceso abierto.
El catálogo no representa toda la producción artística mundial.
Explicar con el repositorio abierto; distinguir diseño de ejecución.

## 3. Fuente y escala
503,480 registros · 54 atributos · 19 departamentos
Verificación de lectura previa; origen interno pendiente de confirmar.
Explicar con el repositorio abierto; distinguir diseño de ejecución.

## 4. Arquitectura
CSV → staging PostgreSQL → esquema relacional → FastAPI
Docker Compose: servicios db y api; volumen persistente.
Explicar con el repositorio abierto; distinguir diseño de ejecución.

## 5. Limpieza y EDA
SQL: nulos, unicidad, fechas, distribuciones y discrepancias.
Preservar raw; no imputar atribuciones ni fechas.
Explicar con el repositorio abierto; distinguir diseño de ejecución.

## 6. Normalización
1NF: listas posicionales. 2NF: separar escalares de obra.
3NF/BCNF: catálogos y perfiles con claves.
4NF: separar créditos, etiquetas y geografías independientes.
Explicar con el repositorio abierto; distinguir diseño de ejecución.

## 7. Consultas avanzadas
Participación y dominio público por departamento.
Ranking cultural, adquisiciones por década y temas.
Resultados SQL pendientes de ejecución.
Explicar con el repositorio abierto; distinguir diseño de ejecución.

## 8. API y pruebas
CRUD en las 12 tablas; claves compuestas y FK.
Swagger local y pruebas de integración.
Explicar con el repositorio abierto; distinguir diseño de ejecución.

## 9. Conclusiones y límites
Modelo candidato reproducible.
Falta ejecutar Docker, validar SQL y confirmar origen con docente.
Explicar con el repositorio abierto; distinguir diseño de ejecución.