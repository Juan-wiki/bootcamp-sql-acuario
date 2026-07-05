# 02 — Tablas, filas, columnas y tipos de datos

## Tabla

Una tabla es como una hoja de cálculo: tiene filas y columnas.

Ejemplo — tabla `species` (especies de peces):

| id | common_name    | scientific_name        | is_freshwater |
|----|----------------|--------------------------|---------------|
| 1  | Pez payaso     | Amphiprion ocellaris     | 0             |
| 2  | Guppy          | Poecilia reticulata      | 1             |
| 3  | Pez ángel      | Pterophyllum scalare     | 1             |

## Filas (registros)

Cada **fila** es un registro individual. En la tabla de arriba, cada fila
es una especie distinta.

## Columnas (campos)

Cada **columna** representa un atributo o característica. En el ejemplo:
`id`, `common_name`, `scientific_name`, `is_freshwater`.

## Tipos de datos básicos

| Tipo       | Uso                                  | Ejemplo                  |
|------------|----------------------------------------|--------------------------|
| INTEGER    | Números enteros                        | `1`, `42`, `-5`           |
| REAL       | Números decimales                      | `3.5`, `24.7`             |
| TEXT       | Cadenas de texto                       | `'Guppy'`                 |
| BOOLEAN*   | Verdadero/falso (SQLite usa 0 y 1)      | `0` (falso), `1` (verdadero) |
| DATE       | Fechas (SQLite las guarda como TEXT)   | `'2026-07-04'`             |

> \* SQLite no tiene un tipo `BOOLEAN` real: internamente usa `INTEGER`
> con valores `0` y `1`.

## Aplicado a nuestro Acuario

- `tanks`: id (INTEGER), name (TEXT), capacity_liters (INTEGER)
- `species`: id (INTEGER), common_name (TEXT), is_freshwater (BOOLEAN)
- `fish`: id (INTEGER), name (TEXT), birth_date (DATE), tank_id (INTEGER), species_id (INTEGER)
- `feedings`: id (INTEGER), fish_id (INTEGER), fed_at (DATE), food_type (TEXT), amount_grams (REAL)