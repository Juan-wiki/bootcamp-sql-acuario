# 03 — Subconsulta en FROM: tabla derivada

Puedes usar un `SELECT` completo como si fuera una tabla, dentro del
`FROM` de otra consulta. Esto se llama **tabla derivada**.

## Sintaxis básica

```sql
SELECT columnas
FROM (SELECT ... ) AS alias_tabla_derivada;
```

## Ejemplo — total de alimento por pez, y luego filtrar sobre eso

```sql
SELECT *
FROM (
    SELECT fish_id, SUM(amount_grams) AS total_gramos
    FROM feedings
    GROUP BY fish_id
) AS totales
WHERE totales.total_gramos > 5;
```

Primero la subconsulta interna calcula el total por pez; luego, la
consulta externa filtra sobre ese resultado ya calculado — algo que
`HAVING` también podría hacer en este caso, pero las tablas derivadas
son más flexibles para cálculos en varios pasos.

## Combinando tabla derivada con JOIN

```sql
SELECT f.name, totales.total_gramos
FROM fish AS f
INNER JOIN (
    SELECT fish_id, SUM(amount_grams) AS total_gramos
    FROM feedings
    GROUP BY fish_id
) AS totales ON f.id = totales.fish_id;
```

Esto trae el nombre real del pez (desde `fish`) junto con el total ya
calculado (desde la tabla derivada).

## Cuándo usar tabla derivada vs CTE

Más adelante (Semana 12) verás las **CTE** (`WITH ... AS`), que
cumplen un propósito similar pero con sintaxis más legible. Por ahora,
la tabla derivada en `FROM` es la forma clásica de lograrlo.
