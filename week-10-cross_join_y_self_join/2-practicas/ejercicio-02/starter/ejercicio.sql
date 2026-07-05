-- =====================================================
-- Ejercicio 02 — SELF JOIN para relaciones jerárquicas
-- =====================================================
-- Instrucciones: descomenta y completa cada consulta.

-- 1. Muestra cada pez junto con el nombre de su progenitor
--    (si tiene), usando LEFT JOIN
-- SELECT cria.name AS pez, padre.name AS progenitor
-- FROM fish AS cria
-- LEFT JOIN fish AS padre ON cria.parent_fish_id = padre.id;

-- 2. Muestra solo los pares confirmados progenitor-cría
--    (usando INNER JOIN)
-- SELECT padre.name AS progenitor, cria.name AS cria
-- FROM fish AS padre
-- INNER JOIN fish AS cria ON cria.parent_fish_id = padre.id;

-- 3. Cuenta cuántas crías tiene cada progenitor (incluyendo los
--    que tienen 0 crías)
-- SELECT padre.name AS progenitor, COUNT(cria.id) AS total_crias
-- FROM fish AS padre
-- LEFT JOIN fish AS cria ON cria.parent_fish_id = padre.id
-- GROUP BY padre.id, padre.name;

-- 4. Muestra los peces de la generación fundadora (sin progenitor)
-- SELECT name FROM fish WHERE parent_fish_id IS NULL;
