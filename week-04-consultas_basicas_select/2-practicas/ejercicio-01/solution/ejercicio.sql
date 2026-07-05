-- =====================================================
-- Ejercicio 01 — SOLUCIÓN
-- =====================================================

SELECT name, birth_date FROM fish;

SELECT DISTINCT species_id FROM fish;

SELECT name, capacity_liters, capacity_liters / 4 AS peces_recomendados
FROM tanks;