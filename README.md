# data-analytics-practicas

# RetailPro — Proyecto de Data Analytics

## Descripción del proyecto

RetailPro es un proyecto de análisis de datos desarrollado con SQL Server y Power BI. Su objetivo es organizar, consultar y analizar información comercial para obtener indicadores que permitan comprender el comportamiento de las ventas de un comercio.

El proyecto utiliza una base de datos relacional denominada `Ventas_Tech_DB (TechStore)` y forma parte de un proceso de aprendizaje práctico en análisis de datos.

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

- **categorias:** almacena las categorías de productos.
- **clientes:** contiene información de los clientes.
- **productos:** registra el catálogo de productos y su relación con las categorías.
- **ventas:** almacena las operaciones comerciales, incluyendo cantidades, precios y fechas.

Las relaciones entre las tablas permiten combinar información comercial para realizar análisis integrados.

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
2. Abrir SQL Server Management Studio y conectarse a una instancia.
3. Abrir el archivo `ventas_tech_db.sql`.
4. Ejecutar el script para crear las tablas, insertar los datos y validar la carga.
5. Abrir los scripts de consultas SQL y ejecutarlos sobre la base de datos creada.
6. Conectar Power BI a SQL Server para importar los datos y desarrollar el modelo analítico.

**Importante:** `ventas_tech_db.sql` contiene instrucciones DROP TABLE. Su ejecución recrea las tablas y elimina los datos existentes en ellas. Utilizarlo solamente cuando se quiera reconstruir la base de datos.

## Autor y repositorio

Repositorio: [data-analytics-practicas](https://github.com/jacobmatias/data-analytics-practicas)

Proyecto desarrollado como práctica de formación en análisis de datos.
