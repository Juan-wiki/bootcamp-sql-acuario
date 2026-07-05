-- =====================================================
-- Ejercicio 02 — GROUP BY y HAVING
-- =====================================================
-- Instrucciones: descomenta y completa cada consulta.

-- 1. Cuenta cuántos peces hay por tanque
-- SELECT tank_id, COUNT(*) AS total_peces FROM fish GROUP BY tank_id;

-- 2. Calcula el total de gramos de alimento por pez (fish_id)
-- SELECT fish_id, SUM(amount_grams) AS total_gramos FROM feedings GROUP BY fish_id;

-- 3. Muestra solo los tanques que tienen más de 1 pez
-- SELECT tank_id, COUNT(*) AS total_peces
-- FROM fish
-- GROUP BY tank_id
-- HAVING COUNT(*) > 1;

-- 4. Muestra los peces cuyo total de alimento acumulado sea mayor a 3 gramos
-- SELECT fish_id, SUM(amount_grams) AS total_gramos
-- FROM feedings
-- GROUP BY fish_id
-- HAVING SUM(amount_grams) > 3;
