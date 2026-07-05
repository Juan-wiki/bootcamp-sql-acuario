# 03 — Generación de secuencias

Además de recorrer jerarquías, `WITH RECURSIVE` sirve para **generar
datos** que no existen en ninguna tabla — como una secuencia de
números o fechas.

## Generar una secuencia de números

```sql
WITH RECURSIVE numeros AS (
    SELECT 1 AS n

    UNION ALL

    SELECT n + 1 FROM numeros WHERE n < 10
)
SELECT * FROM numeros;
```

Esto genera los números del 1 al 10, sin necesidad de una tabla que ya
los contenga.

## Generar una secuencia de fechas — calendario de alimentación

Útil para planear, por ejemplo, un calendario de próximas
alimentaciones:

```sql
WITH RECURSIVE calendario AS (
    SELECT DATE '2026-07-01' AS fecha

    UNION ALL

    SELECT fecha + INTERVAL '1 day'
    FROM calendario
    WHERE fecha < DATE '2026-07-10'
)
SELECT * FROM calendario;
```

Esto genera una fila por cada día entre el 1 y el 10 de julio de 2026
— perfecto para cruzar con la tabla `feedings` y detectar qué días
faltó alimentar a un pez.

## Ejemplo práctico — combinar secuencia de fechas con datos reales

```sql
WITH RECURSIVE calendario AS (
    SELECT DATE '2026-07-01' AS fecha
    UNION ALL
    SELECT fecha + INTERVAL '1 day'
    FROM calendario
    WHERE fecha < DATE '2026-07-07'
)
SELECT c.fecha, COUNT(fd.id) AS alimentaciones_ese_dia
FROM calendario AS c
LEFT JOIN feedings AS fd ON fd.fed_at::date = c.fecha
GROUP BY c.fecha
ORDER BY c.fecha;
```

Esto muestra los 7 días de julio, con el conteo de alimentaciones que
hubo cada día (0 si no hubo ninguna) — útil para detectar días donde
se olvidó alimentar a los peces.
