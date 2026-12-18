# Excel - Limpieza de Datos

Archivo: Sample_Superstore_Cleaned.xlsx
Fuente: Kaggle - Sample Superstore

## Qué se hizo en la limpieza:

- Eliminación de duplicados en Row ID, Order ID y Customer ID
- Eliminación de filas en blanco y valores nulos
- Corrección de formatos de fecha en Order Date y Ship Date (de texto a fecha)
- Estandarización de nombres de columnas (sin espacios extra, sin caracteres raros)
- Eliminación de espacios en blanco al inicio y final de los textos con TRIM
- Revisión de tipos de datos: Sales y Profit como moneda, Quantity como número entero
- Orden de datos por Order Date
- Separación de datos en hojas: Sales, customers, products
- Verificación final: 9,994 filas, sin duplicados

## Resultado:
Base limpia y lista para usar en Power BI y SQL, con datos de 2014 a 2017.
