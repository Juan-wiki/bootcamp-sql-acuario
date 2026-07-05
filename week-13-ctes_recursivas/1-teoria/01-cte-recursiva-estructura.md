# 01 — CTE recursiva: estructura y funcionamiento

Una **CTE recursiva** es una CTE que se referencia **a sí misma**
dentro de su propia definición, repitiéndose hasta que ya no produce
más filas nuevas.

## Sintaxis general

```sql
WITH RECURSIVE nombre_cte AS (
    -- Caso base (ancla): la consulta inicial, sin recursión
    SELECT ...

    UNION ALL

    -- Caso recursivo: referencia a nombre_cte (a sí misma)
    SELECT ...
    FROM tabla
    JOIN nombre_cte ON ...
)
SELECT * FROM nombre_cte;
```

## Las 2 partes obligatorias

1. **Caso base**: la primera consulta, que **no** referencia la CTE.
   Define el punto de partida (ej. "el pez sin progenitor").
2. **Caso recursivo**: una consulta que **sí** referencia la CTE por su
   nombre, y avanza un paso más en cada repetición (ej. "los hijos del
   pez anterior").

## ¿Cómo se ejecuta internamente?

PostgreSQL ejecuta el caso base una vez, y luego repite el caso
recursivo **usando el resultado de la iteración anterior**, hasta que
una iteración no produce ninguna fila nueva. En ese momento, se
detiene automáticamente.

## UNION ALL vs UNION

Se usa `UNION ALL` (no `UNION`) porque es más rápido: no necesita
comprobar duplicados en cada paso. Si tu jerarquía tuviera ciclos (algo
raro pero posible con datos mal cargados), `UNION ALL` podría entrar
en un bucle infinito — por eso siempre hay que asegurar que los datos
no tengan ciclos, o poner un límite de profundidad (lo vemos más
adelante en la teoría 02).
