# 📊 Proyectos SQL Server

Consultas y ejercicios de SQL Server realizados como parte de mi aprendizaje, organizados por tema para facilitar su revisión.

## 🧩 Base de datos

Todos los ejercicios están basados en la estructura de tablas definida en:

`01-base-de-datos/sampledb.sql`

Los ejercicios de procedimientos almacenados requieren además las tablas definidas en:

`01-base-de-datos/tablas-para-procedimientos-almacenados.sql`

## 📁 Estructura del repositorio

| Carpeta | Contenido |
|---|---|
| `01-base-de-datos` | Scripts para crear la base de datos y las tablas usadas en los ejercicios |
| `02-consultas-basicas` | SELECT, DISTINCT, TOP, ORDER BY |
| `03-filtros-y-ordenamiento` | WHERE, operadores de comparación |
| `04-joins-y-conjuntos` | INNER/OUTER JOIN, UNION |
| `05-agrupacion-y-agregacion` | GROUP BY, MAX, COUNT |
| `06-subconsultas` | Subconsultas (subqueries) |
| `07-expresiones-y-funciones` | CASE, funciones de concatenación |
| `08-gestion-de-tablas` | CREATE, ALTER, DROP, UPDATE |
| `09-restricciones-e-indices` | UNIQUE, CHECK, índices |
| `10-procedimientos-almacenados` | Stored procedures |
| `11-transacciones-e-identificadores` | Transacciones, UNIQUEIDENTIFIER/GUID |

## ⚙️ Uso

1. Abrir SQL Server Management Studio.
2. Ejecutar `01-base-de-datos/sampledb.sql` para crear la base de datos.
3. Para los ejercicios de procedimientos almacenados, ejecutar también `01-base-de-datos/tablas-para-procedimientos-almacenados.sql`.
4. Ejecutar las consultas de la carpeta correspondiente al tema que se quiera revisar.

## 📝 Notas

- Todas las consultas parten de la base de datos definida en `01-base-de-datos/sampledb.sql`.
- Se incluyen comentarios en los archivos SQL para facilitar su comprensión.
