-- =====================================================
-- Ejercicio 02 — EXISTS y tabla derivada
-- =====================================================
-- Instrucciones: descomenta y completa cada consulta.

-- 1. Muestra los peces que SÍ tienen al menos una alimentación
--    registrada (usando EXISTS correlacionado)
-- SELECT name FROM fish AS f
-- WHERE EXISTS (
--     SELECT 1 FROM feedings AS fd WHERE fd.fish_id = f.id
-- );

-- 2. Muestra los peces que NUNCA han sido alimentados (NOT EXISTS)
-- SELECT name FROM fish AS f
-- WHERE NOT EXISTS (
--     SELECT 1 FROM feedings AS fd WHERE fd.fish_id = f.id
-- );

-- 3. Usa una tabla derivada para calcular el total de gramos por
--    pez, y muestra solo los que superan 5 gramos en total
-- SELECT * FROM (
--     SELECT fish_id, SUM(amount_grams) AS total_gramos
--     FROM feedings
--     GROUP BY fish_id
-- ) AS totales
-- WHERE totales.total_gramos > 5;

-- 4. Combina la tabla derivada anterior con un JOIN a fish,
--    para mostrar el nombre real del pez junto al total
-- SELECT f.name, totales.total_gramos
-- FROM fish AS f
-- INNER JOIN (
--     SELECT fish_id, SUM(amount_grams) AS total_gramos
--     FROM feedings
--     GROUP BY fish_id
-- ) AS totales ON f.id = totales.fish_id;
