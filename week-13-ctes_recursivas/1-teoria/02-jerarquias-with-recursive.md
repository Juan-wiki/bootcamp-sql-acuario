# 02 — Jerarquías con WITH RECURSIVE

## Ejemplo completo — árbol genealógico de peces

Retomando la columna `parent_fish_id` de la Semana 10, ahora podemos
recorrer **todos los niveles** (no solo padre-hijo directo, sino
nietos, bisnietos, etc.):

```sql
WITH RECURSIVE arbol_genealogico AS (
    -- Caso base: peces sin progenitor (generación fundadora)
    SELECT id, name, parent_fish_id, 1 AS generacion
    FROM fish
    WHERE parent_fish_id IS NULL

    UNION ALL

    -- Caso recursivo: busca los hijos de cada pez ya encontrado
    SELECT f.id, f.name, f.parent_fish_id, ag.generacion + 1
    FROM fish AS f
    INNER JOIN arbol_genealogico AS ag ON f.parent_fish_id = ag.id
)
SELECT * FROM arbol_genealogico
ORDER BY generacion, name;
```

- El caso base arranca con los peces "fundadores" (sin progenitor).
- El caso recursivo busca, en cada vuelta, los hijos de los peces
  encontrados en la vuelta anterior — y así sucesivamente, generación
  tras generación.
- La columna `generacion` se incrementa en cada nivel, permitiéndonos
  ver qué tan profundo está cada pez en el árbol.

## Controlar la profundidad de recursión

Para evitar recorrer demasiados niveles (o loops accidentales), se
puede limitar con una condición dentro del caso recursivo:

```sql
WITH RECURSIVE arbol_genealogico AS (
    SELECT id, name, parent_fish_id, 1 AS generacion
    FROM fish
    WHERE parent_fish_id IS NULL

    UNION ALL

    SELECT f.id, f.name, f.parent_fish_id, ag.generacion + 1
    FROM fish AS f
    INNER JOIN arbol_genealogico AS ag ON f.parent_fish_id = ag.id
    WHERE ag.generacion < 5  -- máximo 5 generaciones
)
SELECT * FROM arbol_genealogico;
```

## Detectar ciclos (protección extra)

Si por error un pez fuera su propio ancestro (dato corrupto), la
recursión podría no terminar nunca. Una forma robusta de protegerse es
llevar un arreglo con el camino recorrido:

```sql
WITH RECURSIVE arbol_genealogico AS (
    SELECT id, name, parent_fish_id, ARRAY[id] AS camino
    FROM fish
    WHERE parent_fish_id IS NULL

    UNION ALL

    SELECT f.id, f.name, f.parent_fish_id, ag.camino || f.id
    FROM fish AS f
    INNER JOIN arbol_genealogico AS ag ON f.parent_fish_id = ag.id
    WHERE NOT f.id = ANY(ag.camino)  -- evita repetir un id ya visitado
)
SELECT * FROM arbol_genealogico;
```

> Nota: `ARRAY[...]` y `ANY()` son sintaxis específica de PostgreSQL
> (no existen en SQLite) — es una de las razones por las que el
> bootcamp migra a PostgreSQL en esta etapa.
