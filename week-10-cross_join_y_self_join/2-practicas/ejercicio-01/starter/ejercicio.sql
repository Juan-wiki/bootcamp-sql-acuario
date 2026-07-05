-- =====================================================
-- Ejercicio 01 — CROSS JOIN para generar combinaciones
-- =====================================================
-- Instrucciones: descomenta y completa cada consulta.

-- 1. Genera todas las combinaciones posibles de tanque y especie
-- SELECT t.name AS tanque, s.common_name AS especie
-- FROM tanks AS t
-- CROSS JOIN species AS s;

-- 2. Cuenta cuántas combinaciones se generaron en total
--    (debería ser: número de tanques × número de especies)
-- SELECT COUNT(*) AS total_combinaciones
-- FROM tanks
-- CROSS JOIN species;
