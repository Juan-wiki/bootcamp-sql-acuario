# Glosario — Semana 14

- **Función de ventana**: función que calcula un valor por fila, mirando un grupo de filas relacionadas, sin colapsar el resultado.
- **OVER()**: cláusula que convierte una función en función de ventana.
- **PARTITION BY**: divide las filas en grupos independientes dentro de la ventana.
- **ROW_NUMBER()**: numera las filas consecutivamente, sin empates.
- **RANK()**: asigna la misma posición a los empates, dejando huecos después.
- **DENSE_RANK()**: asigna la misma posición a los empates, sin dejar huecos.
- **Top-N por grupo**: patrón de filtrar los primeros N resultados de cada partición, usando CTE + función de ventana.
