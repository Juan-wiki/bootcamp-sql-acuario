-- =====================================================
-- Ejercicio 02 — SOLUCIÓN
-- =====================================================

SELECT cria.name AS pez, padre.name AS progenitor
FROM fish AS cria
LEFT JOIN fish AS padre ON cria.parent_fish_id = padre.id;

SELECT padre.name AS progenitor, cria.name AS cria
FROM fish AS padre
INNER JOIN fish AS cria ON cria.parent_fish_id = padre.id;

SELECT padre.name AS progenitor, COUNT(cria.id) AS total_crias
FROM fish AS padre
LEFT JOIN fish AS cria ON cria.parent_fish_id = padre.id
GROUP BY padre.id, padre.name;

SELECT name FROM fish WHERE parent_fish_id IS NULL;
