-- =====================================================
-- Ejercicio 02 — SOLUCIÓN
-- =====================================================

SELECT
    name,
    capacity_liters,
    CASE
        WHEN capacity_liters < 100 THEN 'Pequeño'
        WHEN capacity_liters BETWEEN 100 AND 250 THEN 'Mediano'
        ELSE 'Grande'
    END AS categoria
FROM tanks;

SELECT
    COUNT(CASE WHEN is_freshwater = 1 THEN 1 END) AS total_dulce,
    COUNT(CASE WHEN is_freshwater = 0 THEN 1 END) AS total_salada
FROM species;

WITH clasificacion AS (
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
FROM clasificacion
GROUP BY categoria;
