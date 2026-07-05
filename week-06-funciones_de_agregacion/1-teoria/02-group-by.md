# 02 — GROUP BY

`GROUP BY` agrupa filas que comparten un mismo valor, para aplicar
funciones de agregación **por grupo** en vez de sobre toda la tabla.

## Ejemplo — cuántos peces hay por tanque

```sql
SELECT tank_id, COUNT(*) AS total_peces
FROM fish
GROUP BY tank_id;
```

Esto devuelve una fila por cada `tank_id` distinto, con el conteo de
peces en ese tanque.

## Ejemplo — promedio de alimento por pez

```sql
SELECT fish_id, AVG(amount_grams) AS promedio_gramos
FROM feedings
GROUP BY fish_id;
```

## Regla importante

Toda columna que **no** esté dentro de una función de agregación debe
aparecer también en el `GROUP BY`:

```sql
-- ❌ Esto da error o resultado ambiguo en muchos motores:
SELECT tank_id, name, COUNT(*) FROM fish GROUP BY tank_id;

-- ✅ Correcto: agrupa solo por lo que tiene sentido agrupar
SELECT tank_id, COUNT(*) FROM fish GROUP BY tank_id;
```

## Agrupar por varias columnas

```sql
SELECT tank_id, species_id, COUNT(*) AS total
FROM fish
GROUP BY tank_id, species_id;
```

Agrupa por cada combinación única de tanque + especie.