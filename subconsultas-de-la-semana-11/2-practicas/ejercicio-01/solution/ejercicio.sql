-- =====================================================
-- Ejercicio 01 — SOLUCIÓN
-- =====================================================

SELECT name, capacity_liters
FROM tanks
WHERE capacity_liters > (SELECT AVG(capacity_liters) FROM tanks);

SELECT name FROM fish
WHERE species_id IN (SELECT id FROM species WHERE is_freshwater = 0);

SELECT name FROM tanks
WHERE id NOT IN (SELECT tank_id FROM fish WHERE tank_id IS NOT NULL);
