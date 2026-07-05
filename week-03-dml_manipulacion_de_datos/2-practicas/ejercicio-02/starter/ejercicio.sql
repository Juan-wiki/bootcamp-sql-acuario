-- =====================================================
-- Ejercicio 02 — Actualizar y eliminar registros
-- =====================================================
-- Instrucciones: descomenta y completa cada instrucción.

-- 1. Verifica primero qué peces hay en el tanque de cuarentena (id 2)
-- SELECT * FROM fish WHERE tank_id = 2;

-- 2. Ese pez ya se recuperó: muévelo al tanque Tropical (id 1)
-- UPDATE fish SET tank_id = 1 WHERE id = 3;

-- 3. Cambia la capacidad del Tanque Tropical a 220 litros
-- UPDATE tanks SET capacity_liters = 220 WHERE id = 1;

-- 4. Verifica qué hay en el tanque de cuarentena antes de eliminarlo
-- SELECT * FROM fish WHERE tank_id = 2;

-- 5. Como ya no tiene peces, elimina el tanque de cuarentena (id 2)
-- DELETE FROM tanks WHERE id = 2;