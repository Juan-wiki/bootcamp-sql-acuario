# 02 — FIRST_VALUE y LAST_VALUE

Estas funciones devuelven el **primer** o **último** valor dentro de
una partición, según el orden definido.

## FIRST_VALUE() — primer valor de la partición

```sql
SELECT
    fish_id,
    fed_at,
    amount_grams,
    FIRST_VALUE(amount_grams) OVER (
        PARTITION BY fish_id
        ORDER BY fed_at
    ) AS primera_alimentacion
FROM feedings;
```

Para cada fila, muestra cuántos gramos tuvo la **primera**
alimentación de ese pez (siempre el mismo valor repetido para todas
las filas del mismo pez).

## LAST_VALUE() — cuidado con el marco de ventana por defecto

```sql
SELECT
    fish_id,
    fed_at,
    amount_grams,
    LAST_VALUE(amount_grams) OVER (
        PARTITION BY fish_id
        ORDER BY fed_at
        RANGE BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
    ) AS ultima_alimentacion
FROM feedings;
```

⚠️ **Importante**: por defecto, `LAST_VALUE` sin especificar el marco
(`RANGE BETWEEN ...`) considera solo hasta la fila **actual**, no toda
la partición — dando resultados confusos. Por eso siempre se agrega
explícitamente `RANGE BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING`
para que mire **toda** la partición, del principio al fin.

## Comparar primera vs última alimentación de cada pez

```sql
SELECT DISTINCT
    fish_id,
    FIRST_VALUE(amount_grams) OVER (
        PARTITION BY fish_id ORDER BY fed_at
    ) AS primera,
    LAST_VALUE(amount_grams) OVER (
        PARTITION BY fish_id ORDER BY fed_at
        RANGE BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
    ) AS ultima
FROM feedings;
```
