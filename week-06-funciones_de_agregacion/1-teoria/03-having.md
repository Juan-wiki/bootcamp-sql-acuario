# 03 — HAVING

`HAVING` filtra **grupos** (después de agrupar), mientras que `WHERE`
filtra **filas** (antes de agrupar).

## ¿Por qué no usar WHERE para filtrar grupos?

```sql
-- ❌ Esto NO funciona: WHERE no puede usar COUNT(*)
SELECT tank_id, COUNT(*) AS total
FROM fish
WHERE COUNT(*) > 2
GROUP BY tank_id;
```

`WHERE` se ejecuta **antes** de que existan los grupos, así que no
puede filtrar por un resultado agregado como `COUNT(*)`.

## La forma correcta: usar HAVING

```sql
SELECT tank_id, COUNT(*) AS total
FROM fish
GROUP BY tank_id
HAVING COUNT(*) > 2;
```

Esto muestra solo los tanques que tienen **más de 2 peces**.

## Combinando WHERE + GROUP BY + HAVING

```sql
SELECT tank_id, COUNT(*) AS total
FROM fish
WHERE birth_date > '2025-01-01'
GROUP BY tank_id
HAVING COUNT(*) >= 1;
```

Orden lógico: primero `WHERE` filtra peces nacidos después de 2025-01-01,
luego se agrupan por tanque, y finalmente `HAVING` filtra los grupos
con al menos 1 pez.

## Orden de las cláusulas al escribir la consulta

```
SELECT ... FROM ... WHERE ... GROUP BY ... HAVING ... ORDER BY ... LIMIT ...
```