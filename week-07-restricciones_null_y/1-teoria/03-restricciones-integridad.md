# 03 — Restricciones: integridad de datos

Las restricciones (constraints) protegen la calidad y consistencia de
los datos, evitando que se guarde información inválida.

## Resumen de restricciones vistas hasta ahora

| Restricción     | Qué garantiza                                          |
|-----------------|-----------------------------------------------------------|
| `PRIMARY KEY`   | Identifica de forma única cada fila; no admite NULL ni duplicados |
| `NOT NULL`      | La columna siempre debe tener un valor                     |
| `UNIQUE`        | No puede haber dos filas con el mismo valor en esa columna  |
| `CHECK`         | El valor debe cumplir una condición lógica                 |
| `FOREIGN KEY`   | El valor debe existir en la tabla referenciada              |

## Ejemplo completo — tabla `fish` con restricciones

```sql
CREATE TABLE fish (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    birth_date TEXT,
    tank_id INTEGER NOT NULL,
    species_id INTEGER NOT NULL,
    FOREIGN KEY (tank_id) REFERENCES tanks(id),
    FOREIGN KEY (species_id) REFERENCES species(id)
);
```

- `name NOT NULL`: todo pez debe tener nombre.
- `birth_date` sin `NOT NULL`: puede quedar en `NULL` si no se conoce.
- `tank_id` y `species_id` con `NOT NULL` y `FOREIGN KEY`: todo pez
  debe pertenecer a un tanque y una especie que existan.

## Ver las restricciones de una tabla con PRAGMA

```sql
PRAGMA table_info(fish);
```

Esto muestra cada columna con su tipo, si admite `NULL` (columna
`notnull`), y si tiene valor por defecto.

```sql
PRAGMA foreign_key_list(fish);
```

Esto muestra específicamente las claves foráneas de la tabla.

## Activar la validación de FOREIGN KEY en SQLite

⚠️ Importante: en SQLite, las foreign keys **no se validan por
defecto**. Hay que activarlas explícitamente en cada conexión:

```sql
PRAGMA foreign_keys = ON;
```

Sin esto, SQLite permite insertar un `tank_id` que no existe, aunque
hayas declarado la `FOREIGN KEY`.
