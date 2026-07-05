# 02 — UPDATE: actualizar registros

`UPDATE` modifica valores de filas que **ya existen**.

## Sintaxis básica

```sql
UPDATE nombre_tabla
SET columna = nuevo_valor
WHERE condicion;
```

## Ejemplo — cambiar la capacidad de un tanque

```sql
UPDATE tanks
SET capacity_liters = 250
WHERE id = 1;
```

## ⚠️ El WHERE es crítico

Si olvidas el `WHERE`, **actualizas todas las filas de la tabla**:

```sql
-- ¡PELIGRO! Esto cambia el nombre de TODOS los peces
UPDATE fish
SET name = 'Sin nombre';
```

Siempre verifica primero con un `SELECT` usando el mismo `WHERE`,
antes de correr el `UPDATE`:

```sql
-- Primero verifica qué vas a modificar
SELECT * FROM fish WHERE tank_id = 1;

-- Luego sí actualizas
UPDATE fish
SET tank_id = 2
WHERE tank_id = 1;
```

## Actualizar varias columnas a la vez

```sql
UPDATE fish
SET name = 'Nemo Jr.', birth_date = '2026-01-01'
WHERE id = 1;
```
