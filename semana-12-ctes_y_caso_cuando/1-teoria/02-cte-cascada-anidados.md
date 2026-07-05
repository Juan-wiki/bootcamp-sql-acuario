# 02 — CTE en cascada y anidados

Puedes definir **varias CTE**, separadas por comas, donde una CTE
puede usar el resultado de otra CTE anterior.

## Sintaxis con múltiples CTE

```sql
WITH cte_uno AS (
    SELECT ...
),
cte_dos AS (
    SELECT ... FROM cte_uno ...
)
SELECT * FROM cte_dos;
```

## Ejemplo — encadenar cálculos paso a paso

```sql
WITH totales_por_pez AS (
    SELECT fish_id, SUM(amount_grams) AS total_gramos
    FROM feedings
    GROUP BY fish_id
),
peces_bien_alimentados AS (
    SELECT fish_id, total_gramos
    FROM totales_por_pez
    WHERE total_gramos > 5
)
SELECT f.name, pba.total_gramos
FROM fish AS f
INNER JOIN peces_bien_alimentados AS pba ON f.id = pba.fish_id;
```

Aquí:
1. `totales_por_pez` calcula el total de alimento por pez.
2. `peces_bien_alimentados` filtra ese resultado (solo los que superan
   5 gramos).
3. La consulta principal une eso con `fish` para mostrar el nombre.

## Ventaja de esta estructura

Cada CTE resuelve **un solo problema pequeño**, y la siguiente CTE
construye sobre la anterior — como pasos de una receta. Esto es mucho
más fácil de leer y depurar que anidar subconsultas dentro de
subconsultas.

## Nota sobre CTE recursivas

Existe también la **CTE recursiva** (`WITH RECURSIVE`), que se usa
para jerarquías de profundidad desconocida (por ejemplo, un árbol
genealógico de varias generaciones). Eso se estudia en la **Semana 13**
— por ahora solo trabajamos con CTE no recursivas.
