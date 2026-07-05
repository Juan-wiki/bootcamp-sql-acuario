-- =====================================================
-- Ejercicio 02 — LIKE y filtros combinados
-- =====================================================
-- Instrucciones: descomenta y completa cada consulta.

-- 1. Muestra los peces cuyo nombre contenga la letra 'o'
-- SELECT * FROM fish WHERE name LIKE '%o%';

-- 2. Muestra las especies cuyo nombre común empiece con 'B'
-- SELECT * FROM species WHERE common_name LIKE 'B%';

-- 3. Muestra los peces que NO tengan 'k' en su nombre
-- SELECT * FROM fish WHERE name NOT LIKE '%k%';

-- 4. Combinado: peces en el tanque Marino (id 3), nacidos en 2025,
--    cuyo nombre contenga la letra 'o'
-- SELECT * FROM fish
-- WHERE tank_id = 3
--   AND birth_date BETWEEN '2025-01-01' AND '2025-12-31'
--   AND name LIKE '%o%';

-- 5. Combinado: especies de agua salada (is_freshwater = 0) cuyo
--    nombre NO esté en la lista ('Guppy', 'Betta')
-- SELECT * FROM species
-- WHERE is_freshwater = 0
--   AND common_name NOT IN ('Guppy', 'Betta');