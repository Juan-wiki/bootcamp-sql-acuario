-- =====================================================
-- Ejercicio 01 — SOLUCIÓN
-- =====================================================

SELECT t.name AS tanque, s.common_name AS especie
FROM tanks AS t
CROSS JOIN species AS s;

SELECT COUNT(*) AS total_combinaciones
FROM tanks
CROSS JOIN species;
