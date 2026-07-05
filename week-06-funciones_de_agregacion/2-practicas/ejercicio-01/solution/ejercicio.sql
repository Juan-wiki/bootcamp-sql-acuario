-- =====================================================
-- Ejercicio 01 — SOLUCIÓN
-- =====================================================

SELECT COUNT(*) FROM fish;

SELECT SUM(amount_grams) FROM feedings;

SELECT AVG(capacity_liters) FROM tanks;

SELECT MIN(birth_date) AS mas_viejo, MAX(birth_date) AS mas_joven FROM fish;
