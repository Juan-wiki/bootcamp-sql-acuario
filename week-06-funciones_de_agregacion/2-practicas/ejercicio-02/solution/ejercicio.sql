-- =====================================================
-- Ejercicio 02 — SOLUCIÓN
-- =====================================================

SELECT tank_id, COUNT(*) AS total_peces FROM fish GROUP BY tank_id;

SELECT fish_id, SUM(amount_grams) AS total_gramos FROM feedings GROUP BY fish_id;

SELECT tank_id, COUNT(*) AS total_peces
FROM fish
GROUP BY tank_id
HAVING COUNT(*) > 1;

SELECT fish_id, SUM(amount_grams) AS total_gramos
FROM feedings
GROUP BY fish_id
HAVING SUM(amount_grams) > 3;
