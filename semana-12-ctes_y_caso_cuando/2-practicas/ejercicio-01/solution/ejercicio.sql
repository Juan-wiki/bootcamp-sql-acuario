-- =====================================================
-- Ejercicio 01 — SOLUCIÓN
-- =====================================================

WITH totales AS (
    SELECT fish_id, SUM(amount_grams) AS total_gramos
    FROM feedings
    GROUP BY fish_id
)
SELECT * FROM totales;

WITH totales AS (
    SELECT fish_id, SUM(amount_grams) AS total_gramos
    FROM feedings
    GROUP BY fish_id
),
bien_alimentados AS (
    SELECT * FROM totales WHERE total_gramos > 4
)
SELECT * FROM bien_alimentados;

WITH totales AS (
    SELECT fish_id, SUM(amount_grams) AS total_gramos
    FROM feedings
    GROUP BY fish_id
)
SELECT f.name, t.total_gramos
FROM fish AS f
INNER JOIN totales AS t ON f.id = t.fish_id;
