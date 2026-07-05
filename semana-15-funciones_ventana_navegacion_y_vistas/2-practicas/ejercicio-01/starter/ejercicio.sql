-- =====================================================
-- Ejercicio 01 — LEAD y LAG para comparar filas
-- =====================================================
-- Instrucciones: descomenta y completa cada consulta.

-- 1. Muestra cada alimentación junto con la cantidad de la
--    alimentación anterior del mismo pez (LAG)
-- SELECT
--     fish_id, fed_at, amount_grams,
--     LAG(amount_grams) OVER (PARTITION BY fish_id ORDER BY fed_at) AS anterior
-- FROM feedings;

-- 2. Muestra cada alimentación junto con la cantidad de la
--    siguiente alimentación del mismo pez (LEAD)
-- SELECT
--     fish_id, fed_at, amount_grams,
--     LEAD(amount_grams) OVER (PARTITION BY fish_id ORDER BY fed_at) AS siguiente
-- FROM feedings;

-- 3. Calcula la diferencia en gramos respecto a la
--    alimentación anterior del mismo pez
-- SELECT
--     fish_id, fed_at, amount_grams,
--     amount_grams - LAG(amount_grams) OVER (
--         PARTITION BY fish_id ORDER BY fed_at
--     ) AS diferencia
-- FROM feedings;
