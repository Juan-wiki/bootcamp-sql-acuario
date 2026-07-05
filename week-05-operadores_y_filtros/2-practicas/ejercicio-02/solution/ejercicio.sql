-- =====================================================
-- Ejercicio 02 — SOLUCIÓN
-- =====================================================

SELECT * FROM fish WHERE name LIKE '%o%';

SELECT * FROM species WHERE common_name LIKE 'B%';

SELECT * FROM fish WHERE name NOT LIKE '%k%';

SELECT * FROM fish
WHERE tank_id = 3
  AND birth_date BETWEEN '2025-01-01' AND '2025-12-31'
  AND name LIKE '%o%';

SELECT * FROM species
WHERE is_freshwater = 0
  AND common_name NOT IN ('Guppy', 'Betta');
  