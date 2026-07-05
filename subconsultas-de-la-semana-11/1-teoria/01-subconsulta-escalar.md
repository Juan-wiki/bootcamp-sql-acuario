# 01 — Subconsulta escalar

Una **subconsulta** es un `SELECT` dentro de otro `SELECT`. Una
**subconsulta escalar** es aquella que devuelve **un solo valor** (una
fila, una columna).

## Ejemplo — peces más grandes que el tanque promedio

```sql
SELECT name, capacity_liters
FROM tanks
WHERE capacity_liters > (SELECT AVG(capacity_liters) FROM tanks);
```

La subconsulta `(SELECT AVG(capacity_liters) FROM tanks)` calcula un
único número (el promedio), y la consulta externa lo usa para
comparar.

## Subconsulta escalar en el SELECT (no solo en WHERE)

```sql
SELECT
    name,
    capacity_liters,
    (SELECT AVG(capacity_liters) FROM tanks) AS promedio_general
FROM tanks;
```

Aquí se agrega una columna calculada con el promedio general, repetida
en cada fila — útil para comparar cada tanque contra el promedio.

## Regla importante

Una subconsulta escalar **debe devolver como máximo una fila y una
columna**. Si devuelve más de una fila, SQLite lanza un error.

```sql
-- ❌ Esto falla si hay más de un species_id
SELECT * FROM fish
WHERE species_id = (SELECT id FROM species WHERE is_freshwater = 1);
```

Para eso existen `IN` y `EXISTS`, que veremos a continuación — sirven
cuando la subconsulta puede devolver **varias filas**.
