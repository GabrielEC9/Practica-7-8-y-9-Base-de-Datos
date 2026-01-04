Proyecto: Bases de Datos Relacionales – Tienda en Línea

Integrantes

Gabriel Estrada Castro

Carolina Arcos Martinez

Descripción del dominio del problema

El proyecto modela el funcionamiento de una tienda en línea, permitiendo administrar la información relacionada con clientes, productos, pedidos, pagos y el detalle de cada pedido.
El dominio del problema representa los procesos principales de un sistema de comercio electrónico, como el registro de clientes, la gestión de productos, el control de pedidos, los métodos de pago y el análisis de ventas.

Este esquema sirve como base para el estudio del modelo relacional, el álgebra relacional, el cálculo relacional y su equivalencia con SQL.

Diagrama Entidad–Relación Extendido (EER) y Modelo Relacional

El diseño de la base de datos parte de un Diagrama Entidad–Relación Extendido (EER), en el cual se identifican las siguientes entidades principales:

Clientes

Productos

Pedidos

Pagos

Detalle_Pedido

Las relaciones definidas permiten:

Asociar múltiples pedidos a un cliente.

Relacionar cada pedido con uno o varios productos.

Registrar el pago correspondiente a cada pedido.

Representar la relación muchos a muchos entre pedidos y productos mediante la entidad detalle_pedido.

A partir del EER se obtiene el modelo relacional, implementado en el esquema de la base de datos tienda_linea.

Estructura del repositorio
Scripts Consultas/
├── BaseDeDatos.sql
├── Script Parte 1.sql
├── Script Parte 2.sql
└── Script Parte 3.sql

Instrucciones de instalación, configuración y ejecución

Requisitos:

PostgreSQL 13 o superior

pgAdmin 4

Instalación:

Abrir pgAdmin.

Crear una nueva base de datos llamada:

tienda_linea

Ejecución de scripts

Los archivos SQL se encuentran en la carpeta scripts consultas y deben ejecutarse en el siguiente orden:

BaseDeDatos.sql
Contiene la creación del esquema de la base de datos, tablas, claves primarias y claves foráneas.

Script Parte 1.sql
Incluye consultas básicas de selección, proyección, operadores relacionales y conjuntos.

Script Parte 2.sql
Contiene consultas con reuniones (JOIN), subconsultas, EXISTS y NOT EXISTS.

Script Parte 3.sql
Incluye consultas avanzadas relacionadas con:

Álgebra Relacional

Cálculo Relacional de Tuplas (CRT)

Cálculo Relacional de Dominios (CRD)

Análisis de seguridad y equivalencia entre lenguajes

Cada script puede ejecutarse directamente desde pgAdmin, respetando el orden indicado para evitar errores de dependencias.
