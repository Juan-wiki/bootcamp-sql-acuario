-- =====================================================
-- Ejercicio 01 — Insertar y consultar datos
-- =====================================================
-- Instrucciones: descomenta y completa cada instrucción.

-- 1. Inserta un tanque llamado 'Tanque Comunitario' con 180 litros
-- INSERT INTO tanks (name, capacity_liters) VALUES ('Tanque Comunitario', 180);

-- 2. Inserta 3 especies de una sola vez: Betta (dulce), Tiburón punta
--    blanca (salada), Molly (dulce)
-- INSERT INTO species (common_name, scientific_name, is_freshwater) VALUES
--     ('Betta', 'Betta splendens', 1),
--     ('Tiburón punta blanca', 'Triaenodon obesus', 0),
--     ('Molly', 'Poecilia sphenops', 1);

-- 3. Consulta todos los tanques para verificar que se insertó correctamente
-- SELECT * FROM tanks;

-- 4. Consulta todas las especies para verificar
-- SELECT * FROM species;