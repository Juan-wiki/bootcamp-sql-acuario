-- =====================================================
-- Ejercicio 01 — Agregación básica
-- =====================================================
-- Instrucciones: descomenta y completa cada consulta.

-- 1. Cuenta cuántos peces hay en total
-- SELECT COUNT(*) FROM fish;

-- 2. Suma la cantidad total de gramos de alimento dado (todas las alimentaciones)
-- SELECT SUM(amount_grams) FROM feedings;

-- 3. Calcula el promedio de capacidad de todos los tanques
-- SELECT AVG(capacity_liters) FROM tanks;

-- 4. Encuentra la fecha de nacimiento más antigua y más reciente entre los peces
-- SELECT MIN(birth_date) AS mas_viejo, MAX(birth_date) AS mas_joven FROM fish;