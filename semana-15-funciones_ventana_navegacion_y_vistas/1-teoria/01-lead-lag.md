# 01 — LEAD y LAG: desplazamiento entre filas

`LEAD()` y `LAG()` permiten acceder al valor de **otra fila** (siguiente
o anterior) sin necesidad de un JOIN, dentro de la misma consulta.

## LAG() — mirar la fila anterior

```sql
SELECT
    fish_id,
    fed_at,
    amount_grams,
    LAG(amount_grams) OVER (
        PARTITION BY fish_id
        ORDER BY fed_at
    ) AS gramos_alimentacion_anterior
FROM feedings;
```

Para cada alimentación, muestra cuántos gramos se dieron en la
alimentación **anterior** del mismo pez (según fecha). La primera
alimentación de cada pez no tiene "anterior", así que sale `NULL`.

## LEAD() — mirar la fila siguiente

```sql
SELECT
    fish_id,
    fed_at,
    amount_grams,
    LEAD(amount_grams) OVER (
        PARTITION BY fish_id
        ORDER BY fed_at
    ) AS gramos_alimentacion_siguiente
FROM feedings;
```

Igual que `LAG`, pero mirando hacia adelante. La última alimentación de
cada pez no tiene "siguiente", así que sale `NULL`.

## Calcular la diferencia entre alimentaciones consecutivas

```sql
SELECT
    fish_id,
    fed_at,
    amount_grams,
    amount_grams - LAG(amount_grams) OVER (
        PARTITION BY fish_id
        ORDER BY fed_at
    ) AS diferencia_gramos
FROM feedings;
```

Esto es muy útil para detectar tendencias: si `diferencia_gramos` es
positivo, se le dio más comida que la vez anterior; si es negativo, menos.

## LAG con un valor por defecto (en vez de NULL)

```sql
LAG(amount_grams, 1, 0) OVER (PARTITION BY fish_id ORDER BY fed_at)
```

El segundo argumento (`1`) indica "mirar 1 fila atrás" (por defecto), y
el tercero (`0`) es el valor a usar cuando no existe fila anterior (en
vez de `NULL`).
