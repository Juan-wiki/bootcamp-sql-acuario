# 03 — Filtros combinados

Puedes combinar `AND`, `OR`, `BETWEEN`, `IN` y `LIKE` en una sola
consulta para expresar condiciones complejas.

## Ejemplo — peces jóvenes en tanques grandes

```sql
SELECT * FROM fish
WHERE tank_id IN (SELECT id FROM tanks WHERE capacity_liters > 200)
  AND birth_date > '2025-01-01';
```

## Cuidado con la precedencia de AND / OR

`AND` tiene más prioridad que `OR`. Esto puede dar resultados
inesperados:

```sql
-- Esto NO es lo que parece a simple vista:
SELECT * FROM species
WHERE common_name = 'Guppy' OR common_name = 'Betta' AND is_freshwater = 0;
```

Aquí, `AND` se evalúa primero: es como si dijera "Guppy, O (Betta Y
salada)". Para evitar confusión, usa paréntesis:

```sql
SELECT * FROM species
WHERE (common_name = 'Guppy' OR common_name = 'Betta') AND is_freshwater = 0;
```

## Combinando LIKE + IN + BETWEEN

```sql
SELECT * FROM fish
WHERE name LIKE '%o%'
  AND tank_id IN (1, 3)
  AND birth_date BETWEEN '2025-01-01' AND '2025-12-31';
```

Esta consulta busca peces cuyo nombre contenga "o", que estén en el
tanque 1 o 3, y que hayan nacido durante 2025.
