# 03 — CREATE VIEW: vistas en PostgreSQL

Una **vista** es una consulta guardada con un nombre, que puedes usar
como si fuera una tabla — sin tener que reescribir la consulta cada
vez.

## Sintaxis básica

```sql
CREATE VIEW nombre_vista AS
SELECT ...;
```

## Ejemplo — vista de totales de alimento por pez

```sql
CREATE VIEW resumen_alimentacion AS
SELECT
    f.id AS fish_id,
    f.name,
    SUM(fd.amount_grams) AS total_gramos,
    COUNT(fd.id) AS total_alimentaciones
FROM fish AS f
LEFT JOIN feedings AS fd ON f.id = fd.fish_id
GROUP BY f.id, f.name;
```

Una vez creada, la usas exactamente como una tabla:

```sql
SELECT * FROM resumen_alimentacion
WHERE total_gramos > 5;
```

## Ventajas de usar vistas

- Evitas repetir la misma consulta compleja en muchos lugares.
- Simplifican reportes: en vez de un JOIN + GROUP BY largo, solo
  escribes `SELECT * FROM resumen_alimentacion`.
- Puedes dar acceso a una vista sin exponer las tablas originales
  completas (útil para permisos, más adelante en el bootcamp).

## Eliminar o reemplazar una vista

```sql
DROP VIEW IF EXISTS resumen_alimentacion;

-- O actualizarla directamente:
CREATE OR REPLACE VIEW resumen_alimentacion AS
SELECT ...;
```

## Combinar una vista con un CTE

```sql
WITH top_alimentados AS (
    SELECT * FROM resumen_alimentacion
    ORDER BY total_gramos DESC
    LIMIT 3
)
SELECT * FROM top_alimentados;
```

Las vistas y los CTE se combinan sin problema: una vista es
persistente (queda guardada en la base de datos), mientras que un CTE
solo existe durante esa consulta.
