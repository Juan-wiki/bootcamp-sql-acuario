-- =====================================================
-- Ejercicio 01 — Subconsulta escalar + IN/NOT IN
-- =====================================================
-- Instrucciones: descomenta y completa cada consulta.

-- 1. Muestra los tanques con capacidad mayor al promedio de
--    todos los tanques (subconsulta escalar)
-- SELECT name, capacity_liters
-- FROM tanks
-- WHERE capacity_liters > (SELECT AVG(capacity_liters) FROM tanks);

-- 2. Muestra los peces cuya especie es de agua salada
--    (subconsulta con IN)
-- SELECT name FROM fish
-- WHERE species_id IN (SELECT id FROM species WHERE is_freshwater = 0);

-- 3. Muestra los tanques que NO tienen ningún pez asignado
--    (subconsulta con NOT IN)
-- SELECT name FROM tanks
-- WHERE id NOT IN (SELECT tank_id FROM fish WHERE tank_id IS NOT NULL);
