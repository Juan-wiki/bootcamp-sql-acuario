-- =====================================================
-- Ejercicio 02 — FIRST_VALUE, LAST_VALUE y CREATE VIEW
-- =====================================================
-- Instrucciones: descomenta y completa cada instrucción.

-- 1. Muestra la primera alimentación de cada pez, repetida
--    en todas sus filas
-- SELECT
--     fish_id, fed_at, amount_grams,
--     FIRST_VALUE(amount_grams) OVER (
--         PARTITION BY fish_id ORDER BY fed_at
--     ) AS primera_alimentacion
-- FROM feedings;

-- 2. Muestra la última alimentación de cada pez (con el marco
--    completo, para que funcione correctamente)
-- SELECT
--     fish_id, fed_at, amount_grams,
--     LAST_VALUE(amount_grams) OVER (
--         PARTITION BY fish_id ORDER BY fed_at
--         RANGE BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
--     ) AS ultima_alimentacion
-- FROM feedings;

-- 3. Crea una vista `resumen_alimentacion` con el total y
--    conteo de alimentaciones por pez
-- CREATE VIEW resumen_alimentacion AS
-- SELECT
--     f.id AS fish_id,
--     f.name,
--     SUM(fd.amount_grams) AS total_gramos,
--     COUNT(fd.id) AS total_alimentaciones
-- FROM fish AS f
-- LEFT JOIN feedings AS fd ON f.id = fd.fish_id
-- GROUP BY f.id, f.name;

-- 4. Consulta la vista recién creada, filtrando peces con
--    más de 5 gramos totales
-- SELECT * FROM resumen_alimentacion WHERE total_gramos > 5;
