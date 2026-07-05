# 02 — COALESCE, IFNULL y NULLIF

## COALESCE — devuelve el primer valor que NO sea NULL

```sql
SELECT name, COALESCE(birth_date, 'Fecha desconocida') AS fecha_nacimiento
FROM fish;
```

Si `birth_date` es `NULL`, muestra `'Fecha desconocida'` en su lugar.
`COALESCE` puede recibir más de 2 valores; devuelve el primero que
encuentre distinto de `NULL`.

```sql
SELECT COALESCE(NULL, NULL, 'Nemo', 'Otro') AS resultado;
-- resultado: 'Nemo' (el primer valor no-NULL)
```

## IFNULL — versión de SQLite equivalente a COALESCE con 2 valores

```sql
SELECT name, IFNULL(birth_date, 'Sin registrar') AS fecha
FROM fish;
```

`IFNULL(a, b)` es igual a `COALESCE(a, b)`, pero solo acepta 2
argumentos. Es específico de SQLite (en PostgreSQL se usa `COALESCE`).

## NULLIF — convierte un valor específico en NULL

```sql
SELECT NULLIF(amount_grams, 0) FROM feedings;
```

Si `amount_grams` es `0`, esta función lo convierte en `NULL`. Útil,
por ejemplo, para evitar divisiones entre cero:

```sql
SELECT amount_grams / NULLIF(capacity_liters, 0)
FROM feedings, tanks;
```

Si `capacity_liters` fuera `0`, en vez de dar error de división por
cero, el resultado sería `NULL`.

## Combinando ambas

```sql
SELECT
    name,
    COALESCE(NULLIF(birth_date, ''), 'Sin fecha válida') AS fecha
FROM fish;
```

Esto trata tanto los `NULL` como los textos vacíos `''` de la misma
manera: los reemplaza por `'Sin fecha válida'`.
