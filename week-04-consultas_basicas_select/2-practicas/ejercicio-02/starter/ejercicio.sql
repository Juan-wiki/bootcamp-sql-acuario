-- =====================================================
-- Ejercicio 02 — Filtros y paginación
-- =====================================================
-- Instrucciones: descomenta y completa cada consulta.

-- 1. Muestra solo los peces que viven en el tanque 3 (Tanque Marino)
-- SELECT * FROM fish WHERE tank_id = 3;

-- 2. Muestra los tanques con capacidad mayor a 150 litros
-- SELECT * FROM tanks WHERE capacity_liters > 150;

-- 3. Muestra los peces cuyo nombre empiece con la letra 'D'
-- SELECT * FROM fish WHERE name LIKE 'D%';

-- 4. Muestra todos los peces ordenados por fecha de nacimiento,
--    del más joven al más viejo
-- SELECT * FROM fish ORDER BY birth_date DESC;

-- 5. Muestra los 2 peces más jóvenes solamente
-- SELECT * FROM fish ORDER BY birth_date DESC LIMIT 2;

-- 6. Muestra los tanques ordenados por capacidad, saltando el primero
--    (para "paginar": página 2 con 1 resultado por página)
-- SELECT * FROM tanks ORDER BY capacity_liters LIMIT 1 OFFSET 1;
