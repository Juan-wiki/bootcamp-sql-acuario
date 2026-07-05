-- =====================================================
-- Ejercicio 02 — LEFT JOIN y detección de huérfanos
-- =====================================================
-- Instrucciones: descomenta y completa cada consulta.

-- 1. Muestra todos los peces con sus alimentaciones (si tienen)
-- SELECT f.name, fd.fed_at, fd.amount_grams
-- FROM fish AS f
-- LEFT JOIN feedings AS fd ON f.id = fd.fish_id;

-- 2. Muestra SOLO los peces que nunca han sido alimentados
-- SELECT f.name
-- FROM fish AS f
-- LEFT JOIN feedings AS fd ON f.id = fd.fish_id
-- WHERE fd.id IS NULL;

-- 3. Cuenta cuántas alimentaciones tiene cada pez (incluyendo los
--    que tienen 0, usando LEFT JOIN + COUNT)
-- SELECT f.name, COUNT(fd.id) AS total_alimentaciones
-- FROM fish AS f
-- LEFT JOIN feedings AS fd ON f.id = fd.fish_id
-- GROUP BY f.id, f.name;
