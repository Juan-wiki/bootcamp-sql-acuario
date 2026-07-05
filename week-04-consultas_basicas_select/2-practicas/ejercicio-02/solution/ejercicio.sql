-- =====================================================
-- Ejercicio 02 — SOLUCIÓN
-- =====================================================

SELECT * FROM fish WHERE tank_id = 3;

SELECT * FROM tanks WHERE capacity_liters > 150;

SELECT * FROM fish WHERE name LIKE 'D%';

SELECT * FROM fish ORDER BY birth_date DESC;

SELECT * FROM fish ORDER BY birth_date DESC LIMIT 2;

SELECT * FROM tanks ORDER BY capacity_liters LIMIT 1 OFFSET 1;
