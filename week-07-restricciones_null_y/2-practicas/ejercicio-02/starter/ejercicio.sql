-- =====================================================
-- Ejercicio 02 — Restricciones y PRAGMA
-- =====================================================
-- Instrucciones: descomenta y completa cada instrucción.

-- 1. Crea la tabla `tanks` con: id (PK), name (obligatorio, único),
--    capacity_liters (obligatorio, mayor a 0)
-- CREATE TABLE tanks (
--     id INTEGER PRIMARY KEY,
--     name TEXT NOT NULL UNIQUE,
--     capacity_liters INTEGER NOT NULL CHECK (capacity_liters > 0)
-- );

-- 2. Crea la tabla `fish` con: id (PK), name (obligatorio),
--    birth_date (opcional, puede ser NULL), tank_id (obligatorio,
--    clave foránea a tanks)
-- CREATE TABLE fish (
--     id INTEGER PRIMARY KEY,
--     name TEXT NOT NULL,
--     birth_date TEXT,
--     tank_id INTEGER NOT NULL,
--     FOREIGN KEY (tank_id) REFERENCES tanks(id)
-- );

-- 3. Activa la validación de claves foráneas en esta conexión
-- PRAGMA foreign_keys = ON;

-- 4. Consulta la estructura de la tabla fish para verificar
--    las restricciones aplicadas
-- PRAGMA table_info(fish);

-- 5. Consulta las claves foráneas de la tabla fish
-- PRAGMA foreign_key_list(fish);

-- 6. Intenta insertar un tanque sin nombre (debe fallar por NOT NULL)
-- INSERT INTO tanks (id, capacity_liters) VALUES (1, 100);
