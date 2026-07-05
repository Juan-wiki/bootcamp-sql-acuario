# 03 — CASE WHEN: expresiones condicionales

`CASE WHEN` permite aplicar lógica de "si esto, entonces aquello"
directamente dentro de una consulta SQL.

## Sintaxis básica

```sql
CASE
    WHEN condicion1 THEN resultado1
    WHEN condicion2 THEN resultado2
    ELSE resultado_por_defecto
END
```

## Ejemplo — clasificar tanques por tamaño

```sql
SELECT
    name,
    capacity_liters,
    CASE
        WHEN capacity_liters < 100 THEN 'Pequeño'
        WHEN capacity_liters BETWEEN 100 AND 250 THEN 'Mediano'
        ELSE 'Grande'
    END AS categoria
FROM tanks;
```

## Ejemplo — clasificar peces por su ambiente

```sql
SELECT
    s.common_name,
    CASE
        WHEN s.is_freshwater = 1 THEN 'Agua dulce'
        ELSE 'Agua salada'
    END AS ambiente
FROM species AS s;
```

## CASE WHEN dentro de una función de agregación

Un uso muy poderoso: contar condicionalmente.

```sql
SELECT
    COUNT(CASE WHEN is_freshwater = 1 THEN 1 END) AS total_dulce,
    COUNT(CASE WHEN is_freshwater = 0 THEN 1 END) AS total_salada
FROM species;
```

Esto cuenta, en una sola consulta, cuántas especies son de agua dulce
y cuántas de agua salada — sin necesidad de dos consultas separadas.

## CASE WHEN combinado con CTE

```sql
WITH clasificacion_tanques AS (
    SELECT
        name,
        CASE
            WHEN capacity_liters < 100 THEN 'Pequeño'
            WHEN capacity_liters BETWEEN 100 AND 250 THEN 'Mediano'
            ELSE 'Grande'
        END AS categoria
    FROM tanks
)
SELECT categoria, COUNT(*) AS total
FROM clasificacion_tanques
GROUP BY categoria;
```

Esto cuenta cuántos tanques hay de cada categoría, combinando ambos
conceptos de la semana en un solo reporte.
