-- =====================================================
-- Ejercicio 02 — SOLUCIÓN
-- =====================================================

SELECT tank_id, COUNT(*) AS total
FROM fish
GROUP BY tank_id
HAVING COUNT(*) > 1;

SELECT fish_id, SUM(amount_grams) AS total_gramos
FROM feedings
GROUP BY fish_id
ORDER BY total_gramos DESC;

SELECT * FROM fish
WHERE species_id IN (1, 3)
  AND birth_date > '2025-01-01';

SELECT name, COALESCE(birth_date, 'Sin registrar') AS fecha
FROM fish;

SELECT AVG(amount_grams) AS promedio
FROM feedings
WHERE fed_at >= '2026-07-01';
