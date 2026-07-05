# 01 — INNER JOIN: intersección de tablas

`INNER JOIN` combina filas de dos tablas cuando existe una
coincidencia entre ellas, según una condición (`ON`).

## Sintaxis básica

```sql
SELECT columnas
FROM tabla1
INNER JOIN tabla2 ON tabla1.columna = tabla2.columna;
```

## Ejemplo — peces con el nombre de su especie

Sin JOIN, solo tenemos el `species_id` (un número) en la tabla `fish`.
Con `INNER JOIN`, podemos traer el `common_name` real desde `species`:

```sql
SELECT fish.name, species.common_name
FROM fish
INNER JOIN species ON fish.species_id = species.id;
```

## Usando alias de tabla (más corto y legible)

```sql
SELECT f.name, s.common_name
FROM fish AS f
INNER JOIN species AS s ON f.species_id = s.id;
```

`f` y `s` son alias — nombres cortos para referirse a las tablas sin
repetir el nombre completo.

## JOIN de 3 tablas — peces con tanque y especie

```sql
SELECT f.name AS pez, t.name AS tanque, s.common_name AS especie
FROM fish AS f
INNER JOIN tanks AS t ON f.tank_id = t.id
INNER JOIN species AS s ON f.species_id = s.id;
```

## Punto clave sobre INNER JOIN

`INNER JOIN` **solo muestra** las filas donde hay coincidencia en
ambas tablas. Si un pez tiene un `tank_id` que no existe en `tanks`
(o es `NULL`), ese pez **no aparecerá** en el resultado.
