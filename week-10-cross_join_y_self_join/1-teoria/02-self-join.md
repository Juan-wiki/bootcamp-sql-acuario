# 02 — SELF JOIN: unir una tabla consigo misma

Un `SELF JOIN` es un `JOIN` normal (`INNER` o `LEFT`), pero ambos
"lados" son **la misma tabla**. Se usa cuando una tabla tiene una
columna que **se referencia a sí misma**.

## Preparando el terreno: columna auto-referencial

Para modelar linaje en el Acuario, agregamos una columna a `fish` que
apunta a otro registro de `fish` (su progenitor):

```sql
ALTER TABLE fish ADD COLUMN parent_fish_id INTEGER
    REFERENCES fish(id);
```

## Por qué necesitamos alias distintos

Como es la **misma tabla**, SQL no sabría a cuál instancia te refieres
si escribes `fish.name` dos veces. Por eso usamos **dos alias
distintos** para la misma tabla:

```sql
SELECT
    cria.name AS pez,
    padre.name AS progenitor
FROM fish AS cria
LEFT JOIN fish AS padre ON cria.parent_fish_id = padre.id;
```

- `cria` representa cada pez como "hijo".
- `padre` representa el mismo registro de `fish`, pero visto como
  "padre" de otro.

## Por qué usamos LEFT JOIN aquí (no INNER)

Muchos peces no tienen un progenitor registrado (nacieron fuera del
acuario, o no se sabe). Con `LEFT JOIN`, esos peces igual aparecen,
con `progenitor` en `NULL`. Con `INNER JOIN`, se perderían.
