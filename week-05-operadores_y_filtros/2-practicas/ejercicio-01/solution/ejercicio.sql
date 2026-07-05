-- =====================================================
-- Ejercicio 01 — SOLUCIÓN
-- =====================================================

SELECT * FROM tanks WHERE capacity_liters BETWEEN 100 AND 250;

SELECT * FROM fish WHERE tank_id IN (1, 3);

SELECT * FROM species WHERE common_name NOT IN ('Guppy', 'Betta');

SELECT * FROM fish WHERE birth_date BETWEEN '2025-01-01' AND '2025-12-31';
