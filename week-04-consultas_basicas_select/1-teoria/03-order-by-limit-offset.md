# 03 — ORDER BY, LIMIT y OFFSET

## ORDER BY — ordenar resultados

```sql
SELECT name, capacity_liters
FROM tanks
ORDER BY capacity_liters;
```

Por defecto ordena de forma ascendente (`ASC`). Para descendente:

```sql
SELECT name, capacity_liters
FROM tanks
ORDER BY capacity_liters DESC;
```

## Ordenar por varias columnas

```sql
SELECT * FROM fish
ORDER BY tank_id ASC, name ASC;
```

Primero ordena por tanque, y dentro de cada tanque, por nombre.

## LIMIT — limitar cuántas filas se muestran

```sql
SELECT * FROM fish
ORDER BY birth_date DESC
LIMIT 3;
```

Esto muestra solo los 3 peces más jóvenes.

## OFFSET — saltar filas (paginación)

```sql
SELECT * FROM fish
ORDER BY id
LIMIT 5 OFFSET 5;
```

Esto muestra las filas de la 6 a la 10 (salta las primeras 5, y
muestra las siguientes 5) — útil para "páginas" de resultados.