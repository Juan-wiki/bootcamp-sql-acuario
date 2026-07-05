-- =====================================================
-- Ejercicio 01 — Crear un esquema desde cero
-- =====================================================
-- Instrucciones: descomenta y completa cada CREATE TABLE.

-- 1. Crea la tabla `tanks` con: id (clave primaria), name (obligatorio),
--    capacity_liters (obligatorio, mayor a 0)
-- CREATE TABLE tanks (
--     id INTEGER PRIMARY KEY,
--     name TEXT NOT NULL,
--     capacity_liters INTEGER NOT NULL CHECK (capacity_liters > 0)
-- );

-- 2. Crea la tabla `species` con: id (clave primaria), common_name (obligatorio),
--    scientific_name (único), is_freshwater (obligatorio, por defecto 1)
-- CREATE TABLE species (
--     id INTEGER PRIMARY KEY,
--     common_name TEXT NOT NULL,
--     scientific_name TEXT UNIQUE,
--     is_freshwater INTEGER NOT NULL DEFAULT 1
-- );

-- 3. Crea la tabla `fish` con: id (clave primaria), name (obligatorio),
--    tank_id y species_id (claves foráneas)
-- CREATE TABLE fish (
--     id INTEGER PRIMARY KEY,
--     name TEXT NOT NULL,
--     tank_id INTEGER,
--     species_id INTEGER,
--     FOREIGN KEY (tank_id) REFERENCES tanks(id),
--     FOREIGN KEY (species_id) REFERENCES species(id)
-- );

-- 4. Crea la tabla `feedings` con: id (clave primaria), fish_id (clave foránea,
--    obligatorio), fed_at (obligatorio), amount_grams (mayor a 0)
-- CREATE TABLE feedings (
--     id INTEGER PRIMARY KEY,
--     fish_id INTEGER NOT NULL,
--     fed_at TEXT NOT NULL,
--     amount_grams REAL CHECK (amount_grams > 0),
--     FOREIGN KEY (fish_id) REFERENCES fish(id)
-- );

-- =====================================================
-- Ejercicio 02 — Modificar tablas existentes
-- =====================================================
-- Instrucciones: descomenta y completa cada instrucción.

-- 1. Agrega una columna `scientific_name` (TEXT) a la tabla species
-- ALTER TABLE species ADD COLUMN scientific_name TEXT;

-- 2. Agrega una columna `birth_date` (TEXT) a la tabla fish
-- ALTER TABLE fish ADD COLUMN birth_date TEXT;

-- 3. Crea la tabla `feedings` que faltaba (con fish_id, fed_at, amount_grams)
-- CREATE TABLE feedings (
--     id INTEGER PRIMARY KEY,
--     fish_id INTEGER NOT NULL,
--     fed_at TEXT NOT NULL,
--     amount_grams REAL CHECK (amount_grams > 0),
--     FOREIGN KEY (fish_id) REFERENCES fish(id)
-- );

-- 4. Renombra la tabla `tanks` a `aquarium_tanks` (solo de práctica,
--    luego la puedes dejar así, es solo para practicar la sintaxis)
-- ALTER TABLE tanks RENAME TO aquarium_tanks;

-- 5. Elimina la tabla feedings si por alguna razón ya existiera
--    (usando IF EXISTS para que no dé error)
-- DROP TABLE IF EXISTS feedings;