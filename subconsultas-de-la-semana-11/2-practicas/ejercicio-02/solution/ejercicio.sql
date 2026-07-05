-- =====================================================
-- Ejercicio 02 — SOLUCIÓN
-- =====================================================

SELECT name FROM fish AS f
WHERE EXISTS (
    SELECT 1 FROM feedings AS fd WHERE fd.fish_id = f.id
);

SELECT name FROM fish AS f
WHERE NOT EXISTS (
    SELECT 1 FROM feedings AS fd WHERE fd.fish_id = f.id
);

SELECT * FROM (
    SELECT fish_id, SUM(amount_grams) AS total_gramos
    FROM feedings
    GROUP BY fish_id
) AS totales
WHERE totales.total_gramos > 5;

SELECT f.name, totales.total_gramos
FROM fish AS f
INNER JOIN (
    SELECT fish_id, SUM(amount_grams) AS total_gramos
    FROM feedings
    GROUP BY fish_id
) AS totales ON f.id = totales.fish_id;
