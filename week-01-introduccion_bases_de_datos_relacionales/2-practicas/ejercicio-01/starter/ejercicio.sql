-- =====================================================
-- Ejercicio 01 — Explorar una base de datos existente
-- =====================================================
-- Instrucciones: descomenta cada consulta (quita el --)
-- y ejecútala una por una para explorar la base de datos.

-- 1. Ver todas las tablas que existen en la base de datos
-- SELECT name FROM sqlite_master WHERE type = 'table';

-- 2. Ver la estructura (columnas) de la tabla tanks
-- PRAGMA table_info(tanks);

-- 3. Ver la estructura de la tabla fish
-- PRAGMA table_info(fish);

-- 4. Ver todo el contenido de la tabla species
-- SELECT * FROM species;

-- 5. Contar cuántos registros tiene la tabla fish
-- SELECT COUNT(*) FROM fish;

-- =====================================================
-- Ejercicio 02 — Escribir consultas SELECT básicas
-- =====================================================
-- Instrucciones: descomenta y completa cada consulta.

-- 1. Selecciona el nombre y la fecha de nacimiento de todos los peces
-- SELECT name, birth_date FROM fish;

-- 2. Selecciona el nombre común de todas las especies, renómbralo como "especie"
-- SELECT common_name AS especie FROM species;

-- 3. Selecciona el nombre y la capacidad de todos los tanques
-- SELECT name, capacity_liters FROM tanks;

-- 4. Selecciona el tipo de comida y la cantidad en gramos de todas las alimentaciones
-- SELECT food_type, amount_grams FROM feedings;

-- 5. Selecciona todas las columnas de la tabla tanks
-- SELECT * FROM tanks;