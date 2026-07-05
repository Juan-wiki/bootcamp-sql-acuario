# Diseño relacional con ER — Dominio Acuario 🐠

## Entidades y sus relaciones

## Lectura del diagrama

- Un **tanque** (`tanks`) puede tener **muchos peces** (`fish`) → relación 1 a N.
- Una **especie** (`species`) puede tener **muchos peces** de esa especie → relación 1 a N.
- Un **pez** (`fish`) puede tener **muchas alimentaciones** (`feedings`) → relación 1 a N.

## Esquema resumido

| Tabla      | Columnas clave                                  |
|------------|--------------------------------------------------|
| `tanks`    | `id` (PK), `name`, `capacity_liters`               |
| `species`  | `id` (PK), `common_name`, `scientific_name`, `is_freshwater` |
| `fish`     | `id` (PK), `name`, `birth_date`, `tank_id` (FK), `species_id` (FK) |
| `feedings` | `id` (PK), `fish_id` (FK), `fed_at`, `food_type`, `amount_grams` |

## Por qué este diseño evita duplicación

Si guardáramos el nombre de la especie directamente en cada fila de
`fish` (en vez de un `species_id`), tendríamos que repetir
"Pez payaso" en cada pez de esa especie. Con la clave foránea,
`species` se define **una sola vez**, y todos los peces solo
referencian su `id`.