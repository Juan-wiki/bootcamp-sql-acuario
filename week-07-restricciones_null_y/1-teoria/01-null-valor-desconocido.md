# 01 — NULL: el valor desconocido

`NULL` significa **"no se sabe"** o **"no aplica"** — no es lo mismo
que cero, ni que un texto vacío `''`.

## Ejemplo — diferencia entre NULL, 0 y ''

| Caso                                      | Valor        |
|--------------------------------------------|--------------|
| Un pez no tiene fecha de nacimiento registrada | `NULL`   |
| Un tanque tiene 0 peces                     | `0` (número real) |
| Un pez sin nombre asignado todavía           | `''` (texto vacío, distinto de NULL) |

## NULL en nuestro Acuario

```sql
INSERT INTO fish (name, birth_date, tank_id)
VALUES ('Pez sin fecha', NULL, 1);
```

Aquí `birth_date` queda como `NULL`: no sabemos cuándo nació ese pez,
no es que haya nacido "el día cero".

## Filtrar con IS NULL / IS NOT NULL

⚠️ **Importante**: nunca uses `= NULL`, no funciona como esperas.

```sql
-- ❌ Esto NO encuentra nada, aunque haya NULLs
SELECT * FROM fish WHERE birth_date = NULL;

-- ✅ Forma correcta
SELECT * FROM fish WHERE birth_date IS NULL;

-- ✅ Lo opuesto
SELECT * FROM fish WHERE birth_date IS NOT NULL;
```

## NULL en operaciones y comparaciones

Cualquier operación con `NULL` da como resultado `NULL`:

```sql
SELECT NULL + 5;        -- resultado: NULL
SELECT NULL = NULL;     -- resultado: NULL (¡ni siquiera es TRUE!)
```

Por eso `IS NULL` existe como comparación especial: `NULL` nunca es
"igual" a nada, ni siquiera a otro `NULL`.

## NULL en funciones de agregación

`COUNT(*)` cuenta todas las filas, pero `COUNT(columna)` **ignora**
los `NULL`:

```sql
SELECT COUNT(*) FROM fish;           -- cuenta todas las filas
SELECT COUNT(birth_date) FROM fish;  -- solo cuenta los que tienen fecha
```
