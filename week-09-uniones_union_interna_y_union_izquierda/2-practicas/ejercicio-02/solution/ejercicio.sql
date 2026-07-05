-- =====================================================
-- Ejercicio 02 — SOLUCIÓN
-- =====================================================

SELECT f.name, fd.fed_at, fd.amount_grams
FROM fish AS f
LEFT JOIN feedings AS fd ON f.id = fd.fish_id;

SELECT f.name
FROM fish AS f
LEFT JOIN feedings AS fd ON f.id = fd.fish_id
WHERE fd.id IS NULL;

SELECT f.name, COUNT(fd.id) AS total_alimentaciones
FROM fish AS f
LEFT JOIN feedings AS fd ON f.id = fd.fish_id
GROUP BY f.id, f.name;
