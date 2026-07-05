-- =====================================================
-- Ejercicio 01 — BETWEEN e IN
-- =====================================================
-- Instrucciones: descomenta y completa cada consulta.

-- 1. Muestra los tanques con capacidad entre 100 y 250 litros (inclusive)
-- SELECT * FROM tanks WHERE capacity_liters BETWEEN 100 AND 250;

-- 2. Muestra los peces que están en el tanque 1 o en el tanque 3
-- SELECT * FROM fish WHERE tank_id IN (1, 3);

-- 3. Muestra las especies que NO son 'Guppy' ni 'Betta'
-- SELECT * FROM species WHERE common_name NOT IN ('Guppy', 'Betta');

-- 4. Muestra los peces nacidos entre el 2025-01-01 y el 2025-12-31
-- SELECT * FROM fish WHERE birth_date BETWEEN '2025-01-01' AND '2025-12-31';
