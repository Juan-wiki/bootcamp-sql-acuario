# 02 — Restricciones: NOT NULL, DEFAULT, UNIQUE, CHECK

Las restricciones (*constraints*) son reglas que SQLite aplica
automáticamente para proteger la calidad de los datos.

## NOT NULL

Obliga a que la columna siempre tenga un valor (no puede quedar vacía).

```sql
name TEXT NOT NULL
```

## DEFAULT

Define un valor automático si no se especifica ninguno al insertar.

```sql
is_freshwater INTEGER NOT NULL DEFAULT 1
```

Si insertas una especie sin indicar `is_freshwater`, se guardará `1`
automáticamente.

## UNIQUE

Impide que dos filas tengan el mismo valor en esa columna.

```sql
scientific_name TEXT UNIQUE
```

No puede haber dos especies con el mismo nombre científico.

## CHECK

Valida que el valor cumpla una condición antes de guardarlo.

```sql
capacity_liters INTEGER NOT NULL CHECK (capacity_liters > 0)
```

Esto evita que se guarde un tanque con capacidad negativa o cero.

## Ejemplo combinando varias restricciones — tabla `feedings`

```sql
CREATE TABLE feedings (
    id INTEGER PRIMARY KEY,
    fish_id INTEGER NOT NULL,
    fed_at TEXT NOT NULL,
    food_type TEXT NOT NULL DEFAULT 'Escamas',
    amount_grams REAL CHECK (amount_grams > 0),
    FOREIGN KEY (fish_id) REFERENCES fish(id)
);
```