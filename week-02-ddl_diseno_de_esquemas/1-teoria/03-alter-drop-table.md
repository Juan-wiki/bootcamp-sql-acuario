# 03 — ALTER TABLE y DROP TABLE

## ALTER TABLE — agregar una columna

```sql
ALTER TABLE fish ADD COLUMN color TEXT;
```

Esto agrega una nueva columna `color` a la tabla `fish` ya existente.

> ⚠️ SQLite tiene soporte limitado de `ALTER TABLE`: permite agregar
> columnas fácilmente, pero **no permite** eliminar o modificar
> columnas directamente (hay que recrear la tabla para eso).

## ALTER TABLE — renombrar una tabla

```sql
ALTER TABLE fish RENAME TO aquarium_fish;
```

## DROP TABLE — eliminar una tabla completa

```sql
DROP TABLE feedings;
```

⚠️ Esto borra la tabla **y todos sus datos**, de forma permanente.

## DROP TABLE IF EXISTS — más seguro

```sql
DROP TABLE IF EXISTS feedings;
```

Evita un error si la tabla ya no existe (útil en scripts que se
ejecutan varias veces).