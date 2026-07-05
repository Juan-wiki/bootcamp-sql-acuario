-- =====================================================
-- Ejercicio 01 — SELECT básico
-- =====================================================
-- Instrucciones: descomenta y completa cada consulta.

-- 1. Selecciona solo el nombre y la fecha de nacimiento de todos los peces
-- SELECT name, birth_date FROM fish;

-- 2. Selecciona los nombres únicos de especies presentes en fish (sin repetir)
--    (pista: usa DISTINCT sobre species_id, o mejor, sobre el nombre común
--    combinando con species — eso lo veremos con JOIN más adelante;
--    por ahora, solo lista los species_id distintos usados)
-- SELECT DISTINCT species_id FROM fish;

-- 3. Selecciona nombre y capacidad de los tanques, calculando cuántos
--    peces pequeños caben (capacidad / 4), con alias "peces_recomendados"
-- SELECT name, capacity_liters, capacity_liters / 4 AS peces_recomendados
-- FROM tanks;