-- =====================================================
-- Ejercicio 02 — Informes con filtros y agregación
-- =====================================================
-- Instrucciones: descomenta y completa cada consulta.

-- 1. Muestra cuántos peces hay por tanque, solo para tanques
--    con más de 1 pez
-- SELECT tank_id, COUNT(*) AS total
-- FROM fish
-- GROUP BY tank_id
-- HAVING COUNT(*) > 1;

-- 2. Muestra el total de alimento dado por pez, ordenado de
--    mayor a menor
-- SELECT fish_id, SUM(amount_grams) AS total_gramos
-- FROM feedings
-- GROUP BY fish_id
-- ORDER BY total_gramos DESC;

-- 3. Muestra los peces de agua dulce (usando species) nacidos
--    después de 2025-01-01 -- (sin JOIN todavía, filtra por
--    species_id conocido, ej. 1 o 3)
-- SELECT * FROM fish
-- WHERE species_id IN (1, 3)
--   AND birth_date > '2025-01-01';

-- 4. Muestra el nombre y fecha de nacimiento de todos los peces,
--    reemplazando NULL por 'Sin registrar'
-- SELECT name, COALESCE(birth_date, 'Sin registrar') AS fecha
-- FROM fish;

-- 5. Muestra el promedio de alimento (gramos) por alimentación,
--    solo considerando fechas desde el 2026-07-01
-- SELECT AVG(amount_grams) AS promedio
-- FROM feedings
-- WHERE fed_at >= '2026-07-01';
