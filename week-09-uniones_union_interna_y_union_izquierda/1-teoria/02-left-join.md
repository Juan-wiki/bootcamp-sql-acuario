# 02 — LEFT JOIN: mantener la tabla izquierda

`LEFT JOIN` muestra **todas las filas de la tabla izquierda**, tengan
o no coincidencia en la tabla derecha. Cuando no hay coincidencia, las
columnas de la derecha aparecen como `NULL`.

## Sintaxis básica

```sql
SELECT columnas
FROM tabla_izquierda
LEFT JOIN tabla_derecha ON tabla_izquierda.columna = tabla_derecha.columna;
```

## Ejemplo — todos los peces, tengan o no alimentaciones registradas

```sql
SELECT f.name, fd.fed_at, fd.amount_grams
FROM fish AS f
LEFT JOIN feedings AS fd ON f.id = fd.fish_id;
```

Si un pez nunca ha sido alimentado (no tiene filas en `feedings`),
igual aparece en el resultado, con `fed_at` y `amount_grams` en `NULL`.

## Detectar "huérfanos" (filas sin coincidencia)

Este es uno de los usos más poderosos de `LEFT JOIN`: encontrar
registros que **no tienen** relación.

```sql
SELECT f.name
FROM fish AS f
LEFT JOIN feedings AS fd ON f.id = fd.fish_id
WHERE fd.id IS NULL;
```

Esto muestra los peces que **nunca** han sido alimentados — porque si
no hubo coincidencia, `fd.id` queda `NULL`.

## Diferencia clave con INNER JOIN

| JOIN         | Qué muestra                                                  |
|--------------|-----------------------------------------------------------------|
| `INNER JOIN` | Solo filas con coincidencia en ambas tablas                      |
| `LEFT JOIN`  | Todas las filas de la izquierda, con o sin coincidencia a la derecha |
