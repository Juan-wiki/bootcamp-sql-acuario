-- =====================================================
-- Ejercicio 01 — SOLUCIÓN
-- =====================================================

SELECT f.name, s.common_name
FROM fish AS f
INNER JOIN species AS s ON f.species_id = s.id;

SELECT f.name, t.name AS tanque
FROM fish AS f
INNER JOIN tanks AS t ON f.tank_id = t.id;

SELECT f.name AS pez, t.name AS tanque, s.common_name AS especie
FROM fish AS f
INNER JOIN tanks AS t ON f.tank_id = t.id
INNER JOIN species AS s ON f.species_id = s.id;
