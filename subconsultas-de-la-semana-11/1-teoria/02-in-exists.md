# 02 — IN, NOT IN, EXISTS, NOT EXISTS

## Subconsulta con IN

`IN` acepta una subconsulta que devuelve **varias filas** (una sola
columna).

```sql
SELECT name FROM fish
WHERE species_id IN (SELECT id FROM species WHERE is_freshwater = 1);
```

Muestra los peces cuya especie es de agua dulce.

## Subconsulta con NOT IN

```sql
SELECT name FROM tanks
WHERE id NOT IN (SELECT tank_id FROM fish WHERE tank_id IS NOT NULL);
```

Muestra los tanques que **no tienen ningún pez** asignado.

> ⚠️ Cuidado: si la subconsulta de un `NOT IN` devuelve algún `NULL`,
> el resultado completo puede quedar vacío inesperadamente. Es más
> seguro usar `NOT EXISTS` en esos casos.

## EXISTS — ¿existe al menos una fila?

`EXISTS` no le importa el contenido, solo si la subconsulta devuelve
**alguna fila**. Suele ser una subconsulta **correlacionada** (hace
referencia a la consulta externa).

```sql
SELECT name FROM fish AS f
WHERE EXISTS (
    SELECT 1 FROM feedings AS fd
    WHERE fd.fish_id = f.id
);
```

Muestra los peces que **sí tienen** al menos una alimentación
registrada. Fíjate que `fd.fish_id = f.id` conecta la subconsulta con
la fila actual de la consulta externa — eso la hace "correlacionada".

## NOT EXISTS — lo opuesto

```sql
SELECT name FROM fish AS f
WHERE NOT EXISTS (
    SELECT 1 FROM feedings AS fd
    WHERE fd.fish_id = f.id
);
```

Muestra los peces que **nunca** han sido alimentados — el mismo
resultado que obtuvimos con `LEFT JOIN ... WHERE ... IS NULL` en la
Semana 09, pero escrito de otra forma.

## ¿IN/EXISTS o JOIN? ¿Cuál usar?

- Si solo necesitas **filtrar** filas (no traer columnas de la otra
  tabla), `IN`/`EXISTS` suele ser más claro.
- Si necesitas **mostrar columnas** de ambas tablas, `JOIN` es mejor.
- Para verificar existencia, `EXISTS` suele ser más eficiente que `IN`
  con subconsultas grandes.
  