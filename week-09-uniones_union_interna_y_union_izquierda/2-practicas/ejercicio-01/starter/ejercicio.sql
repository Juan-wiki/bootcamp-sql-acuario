-- =====================================================
-- Ejercicio 01 — INNER JOIN básico y multi-tabla
-- =====================================================
-- Instrucciones: descomenta y completa cada consulta.

-- 1. Muestra el nombre del pez y el nombre común de su especie
-- SELECT f.name, s.common_name
-- FROM fish AS f
-- INNER JOIN species AS s ON f.species_id = s.id;

-- 2. Muestra el nombre del pez y el nombre de su tanque
-- SELECT f.name, t.name AS tanque
-- FROM fish AS f
-- INNER JOIN tanks AS t ON f.tank_id = t.id;

-- 3. Muestra pez, tanque y especie juntos (JOIN de 3 tablas)
-- SELECT f.name AS pez, t.name AS tanque, s.common_name AS especie
-- FROM fish AS f
-- INNER JOIN tanks AS t ON f.tank_id = t.id
-- INNER JOIN species AS s ON f.species_id = s.id;
