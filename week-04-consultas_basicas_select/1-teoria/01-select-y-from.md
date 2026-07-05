# 01 — SELECT y FROM

`SELECT` indica **qué** columnas quieres ver, `FROM` indica **de qué
tabla**.

## Orden lógico de ejecución (importante)

Aunque escribes `SELECT` primero, SQLite lo ejecuta en este orden:

1. `FROM` — identifica la tabla
2. `WHERE` — filtra filas (la vemos la próxima teoría)
3. `SELECT` — elige columnas
4. `ORDER BY` — ordena el resultado

## Seleccionar columnas específicas

```sql
SELECT name, capacity_liters
FROM tanks;
```

## Seleccionar con expresiones calculadas

```sql
SELECT name, capacity_liters, capacity_liters / 4 AS peces_recomendados
FROM tanks;
```

Aquí `capacity_liters / 4` es una fórmula simple (regla general: ~4
litros por pez pequeño), y `AS peces_recomendados` le pone nombre a
esa columna calculada.

## Eliminar filas duplicadas con DISTINCT

```sql
SELECT DISTINCT is_freshwater
FROM species;
```

Esto muestra solo los valores únicos (en este caso, `0` y `1`), sin
repetir.