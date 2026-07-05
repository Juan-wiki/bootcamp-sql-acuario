# 01 — INSERT INTO: insertar datos

`INSERT INTO` agrega nuevas filas a una tabla.

## Sintaxis básica (fila única)

```sql
INSERT INTO nombre_tabla (columna1, columna2)
VALUES (valor1, valor2);
```

## Ejemplo — insertar un tanque nuevo

```sql
INSERT INTO tanks (name, capacity_liters)
VALUES ('Tanque Marino', 300);
```

> Nota: no incluimos `id` porque es `PRIMARY KEY` y SQLite lo asigna
> automáticamente.

## Insertar múltiples filas a la vez

```sql
INSERT INTO species (common_name, scientific_name, is_freshwater)
VALUES
    ('Betta', 'Betta splendens', 1),
    ('Tiburón punta blanca', 'Triaenodon obesus', 0),
    ('Molly', 'Poecilia sphenops', 1);
```

Cada fila va entre paréntesis, separadas por comas.

## Insertar sin especificar columnas (no recomendado)

```sql
INSERT INTO tanks VALUES (NULL, 'Tanque de Prueba', 100);
```

Funciona, pero es frágil: si cambias el orden de las columnas de la
tabla, este INSERT se rompe. Siempre es mejor especificar las columnas.
