-- =====================================================
-- Ejercicio 02 — SOLUCIÓN
-- =====================================================

SELECT * FROM fish WHERE tank_id = 2;

UPDATE fish SET tank_id = 1 WHERE id = 3;

UPDATE tanks SET capacity_liters = 220 WHERE id = 1;

SELECT * FROM fish WHERE tank_id = 2;

DELETE FROM tanks WHERE id = 2;