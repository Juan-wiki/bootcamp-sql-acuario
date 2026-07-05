-- =====================================================
-- Ejercicio 01 — Manejo de NULL
-- =====================================================
-- Instrucciones: descomenta y completa cada consulta.

-- 1. Muestra los peces que NO tienen fecha de nacimiento registrada
-- SELECT * FROM fish WHERE birth_date IS NULL;

-- 2. Muestra los peces que SÍ tienen tanque asignado
-- SELECT * FROM fish WHERE tank_id IS NOT NULL;

-- 3. Muestra el nombre y la fecha de nacimiento, mostrando
--    'Sin registrar' cuando sea NULL
-- SELECT name, COALESCE(birth_date, 'Sin registrar') AS fecha
-- FROM fish;

-- 4. Cuenta cuántos peces tienen fecha de nacimiento registrada
--    (recuerda: COUNT(columna) ignora los NULL)
-- SELECT COUNT(birth_date) FROM fish;
