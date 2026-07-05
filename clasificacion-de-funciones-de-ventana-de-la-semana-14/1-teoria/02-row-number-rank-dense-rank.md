# 02 — ROW_NUMBER, RANK y DENSE_RANK

Estas 3 funciones asignan una posición a cada fila, pero se comportan
distinto ante **empates**.

## ROW_NUMBER() — siempre números consecutivos, sin empates

```sql
SELECT
    fish_id,
    SUM(amount_grams) AS total_gramos,
    ROW_NUMBER() OVER (ORDER BY SUM(amount_grams) DESC) AS posicion
FROM feedings
GROUP BY fish_id;
```

Aunque dos peces tengan exactamente el mismo total, `ROW_NUMBER()` les
da números **distintos** (1, 2, 3, 4...) — desempata arbitrariamente
según el orden interno.

## RANK() — deja "huecos" después de un empate

```sql
SELECT
    fish_id,
    SUM(amount_grams) AS total_gramos,
    RANK() OVER (ORDER BY SUM(amount_grams) DESC) AS posicion
FROM feedings
GROUP BY fish_id;
```

Si dos peces empatan en el 1er lugar, ambos reciben posición `1`, y el
siguiente pez recibe posición `3` (se **salta** el 2).

## DENSE_RANK() — no deja huecos después de un empate

```sql
SELECT
    fish_id,
    SUM(amount_grams) AS total_gramos,
    DENSE_RANK() OVER (ORDER BY SUM(amount_grams) DESC) AS posicion
FROM feedings
GROUP BY fish_id;
```

Si dos peces empatan en el 1er lugar, ambos reciben posición `1`, y el
siguiente pez recibe posición `2` (sin saltos).

## Tabla comparativa (ejemplo con empate)

| Pez     | Total gramos | ROW_NUMBER | RANK | DENSE_RANK |
|---------|---------------|------------|------|-------------|
| Nemo    | 10             | 1          | 1    | 1            |
| Dory    | 10             | 2          | 1    | 1            |
| Bubbles | 8              | 3          | 3    | 2            |

Nemo y Dory empatan en 10 gramos: `RANK` le da posición 3 a Bubbles
(salta el 2), mientras `DENSE_RANK` le da posición 2 (sin saltos).
