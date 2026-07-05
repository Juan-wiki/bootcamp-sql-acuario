# 01 — CTE básico: la cláusula WITH

Una **CTE** (Common Table Expression, "expresión de tabla común") es
un resultado nombrado y temporal, definido con `WITH`, que puedes usar
como si fuera una tabla dentro de la consulta principal.

## Sintaxis básica

```sql
WITH nombre_cte AS (
    SELECT ...
)
SELECT * FROM nombre_cte;
```

## Ejemplo — total de alimento por pez, como CTE

```sql
WITH totales_por_pez AS (
    SELECT fish_id, SUM(amount_grams) AS total_gramos
    FROM feedings
    GROUP BY fish_id
)
SELECT * FROM totales_por_pez
WHERE total_gramos > 5;
```

Compara esto con la tabla derivada que vimos en la Semana 11 — hace
exactamente lo mismo, pero es más legible porque el `WITH` va primero
y le da un nombre claro al bloque.

## CTE + JOIN

```sql
WITH totales_por_pez AS (
    SELECT fish_id, SUM(amount_grams) AS total_gramos
    FROM feedings
    GROUP BY fish_id
)
SELECT f.name, t.total_gramos
FROM fish AS f
INNER JOIN totales_por_pez AS t ON f.id = t.fish_id;
```

## ¿Por qué usar CTE en vez de subconsulta en FROM?

- Se lee de arriba hacia abajo, como pasos: "primero calculo esto,
  luego uso eso".
- Si necesitas usar el mismo resultado **varias veces** en la misma
  consulta, defines la CTE una sola vez y la referencias las veces
  que quieras (evitas repetir la misma subconsulta).
  