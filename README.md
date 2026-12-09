# data-analytics-practicas

# RetailPro — Proyecto de Data Analytics

## Descripción del proyecto
RetailPro es un proyecto de análisis de datos desarrollado sobre una base de datos relacional denominada `Ventas_Tech_DB (TechStore)`. El proyecto utiliza SQL Server para la gestión y consulta de información comercial, y Power BI para el modelado, análisis y visualización de los datos.

## Objetivos

- Diseñar y construir una base de datos relacional.
- Gestionar información de clientes, productos, categorías y ventas.
- Desarrollar consultas SQL para responder preguntas de negocio.
- Analizar facturación, unidades vendidas y comportamiento comercial.
- Integrar los datos con Power BI para su visualización.
- Aplicar medidas DAX e inteligencia temporal.

## Herramientas utilizadas

| Herramienta | Uso |
|---|---|
| SQL Server | Gestión y consulta de datos |
| SQL Server Management Studio | Ejecución de scripts SQL |
| Power BI | Modelado y visualización |
| DAX | Creación de medidas e indicadores |
| GitHub | Control de versiones y documentación |

## Modelo de datos

La base de datos está compuesta por cuatro tablas principales:

- **categorias:** identificada por `id_categoria`.
- **clientes:** identificada por `id_cliente`.
- **productos:** identificada por `id_producto`, relacionada con categorías mediante `id_categoria`.
- **ventas:** registra las operaciones comerciales y se relaciona con clientes mediante `id_cliente` y productos mediante `id_producto`.

Las relaciones permiten integrar información de clientes, productos, categorías y ventas para realizar análisis comerciales.

## Consultas SQL desarrolladas

El proyecto incluye diferentes tipos de consultas:

- Consultas básicas de selección y filtrado.
- Funciones de agregación como SUM, COUNT y AVG.
- Agrupaciones mediante GROUP BY.
- Relaciones entre tablas mediante INNER JOIN y LEFT JOIN.
- Combinación de resultados mediante UNION ALL.
- Subconsultas y expresiones CASE.
- Análisis de facturación y ranking de productos.

## Integración con Power BI

Los datos se utilizan para desarrollar un modelo analítico en Power BI.

Se trabaja con:
- Modelado relacional.
- Dimensión de fechas.
- Medidas DAX.
- Indicadores de facturación.
- Análisis temporal de ventas.
- Validación de resultados mediante matrices.

## Estructura del repositorio

```text
data-analytics-practicas/
│
├── consultas_basicas/
├── modulo3_ejercicioPractica/
├── ventas_tech_db.sql
├── modulo3_unidad1_diseno.sql
├── m4_consultas_negocio.sql
├── entregable5.sql
└── README.md
```

## Cómo ejecutar el proyecto

1. Instalar SQL Server y SQL Server Management Studio.
2. Conectarse a una instancia de SQL Server.
3. Ejecutar `ventas_tech_db.sql` para crear y cargar la base de datos.
4. Ejecutar los scripts de diseño y consultas según el módulo correspondiente.
5. Verificar los resultados de las consultas SQL.
6. Conectar Power BI a SQL Server para importar los datos y construir el modelo analítico.

**Precaución:** el script de creación contiene instrucciones `DROP TABLE`, que eliminan las tablas existentes antes de recrearlas. Ejecutarlo únicamente cuando se desee reconstruir la base de datos.

**Importante:** `ventas_tech_db.sql` contiene instrucciones DROP TABLE. Su ejecución recrea las tablas y elimina los datos existentes en ellas. Utilizarlo solamente cuando se quiera reconstruir la base de datos.

## Autor y repositorio

Repositorio: [data-analytics-practicas](https://github.com/jacobmatias/data-analytics-practicas)

Proyecto desarrollado como práctica de formación en análisis de datos.
