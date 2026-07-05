-- =====================================================
-- Ejercicio 01 — SOLUCIÓN
-- =====================================================

SELECT * FROM fish WHERE birth_date IS NULL;

SELECT * FROM fish WHERE tank_id IS NOT NULL;

SELECT name, COALESCE(birth_date, 'Sin registrar') AS fecha
FROM fish;

SELECT COUNT(birth_date) FROM fish;