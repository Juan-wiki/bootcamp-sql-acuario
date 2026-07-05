# 03 — Filtrar top-N por grupo con CTE

Un problema muy común: "muéstrame el pez más alimentado **de cada
tanque**" (no el más alimentado global, sino el top de cada grupo).

## ⚠️ Por qué no puedes filtrar directamente con WHERE

```sql
-- ❌ Esto da error: no se puede usar una función de ventana en WHERE
SELECT *, ROW_NUMBER() OVER (PARTITION BY tank_id ORDER BY total DESC) AS pos
FROM ...
WHERE pos = 1;
```

Las funciones de ventana se calculan **después** de `WHERE` en el
orden lógico de ejecución — por eso no puedes filtrar por ellas
directamente en la misma consulta.

## Solución: usar un CTE para separar los pasos

```sql
WITH ranking_por_tanque AS (
    SELECT
        f.name,
        f.tank_id,
        SUM(fd.amount_grams) AS total_gramos,
        ROW_NUMBER() OVER (
            PARTITION BY f.tank_id
            ORDER BY SUM(fd.amount_grams) DESC
        ) AS posicion
    FROM fish AS f
    INNER JOIN feedings AS fd ON f.id = fd.fish_id
    GROUP BY f.id, f.name, f.tank_id
)
SELECT * FROM ranking_por_tanque
WHERE posicion = 1;
```

1. El CTE calcula el ranking (con la función de ventana).
2. La consulta externa filtra sobre el resultado ya calculado del CTE.

## Top 2 por grupo (no solo el primero)

```sql
WITH ranking_por_tanque AS (
    SELECT
        f.name,
        f.tank_id,
        SUM(fd.amount_grams) AS total_gramos,
        RANK() OVER (
            PARTITION BY f.tank_id
            ORDER BY SUM(fd.amount_grams) DESC
        ) AS posicion
    FROM fish AS f
    INNER JOIN feedings AS fd ON f.id = fd.fish_id
    GROUP BY f.id, f.name, f.tank_id
)
SELECT * FROM ranking_por_tanque
WHERE posicion <= 2;
```
