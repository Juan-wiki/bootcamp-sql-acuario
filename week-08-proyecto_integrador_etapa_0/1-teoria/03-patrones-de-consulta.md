# Patrones de consulta frecuentes

## Patrón: "contar por categoría"

```sql
SELECT tank_id, COUNT(*) AS total
FROM fish
GROUP BY tank_id;
```

## Patrón: "top N" (los primeros N según un criterio)

```sql
SELECT * FROM fish
ORDER BY birth_date DESC
LIMIT 3;
```

## Patrón: "filtrar y luego agregar"

```sql
SELECT tank_id, AVG(amount_grams) AS promedio
FROM feedings
WHERE fed_at >= '2026-01-01'
GROUP BY tank_id;
```

## Patrón: "grupos que cumplen una condición"

```sql
SELECT species_id, COUNT(*) AS total
FROM fish
GROUP BY species_id
HAVING COUNT(*) >= 2;
```

## Patrón: "reemplazar NULL en un reporte"

```sql
SELECT name, COALESCE(birth_date, 'Desconocida') AS fecha
FROM fish;
```

## Patrón: "verificar antes de modificar" (buena práctica)

```sql
-- Paso 1: verificar
SELECT * FROM fish WHERE tank_id = 2;

-- Paso 2: recién ahí modificar
UPDATE fish SET tank_id = 1 WHERE tank_id = 2;
```
