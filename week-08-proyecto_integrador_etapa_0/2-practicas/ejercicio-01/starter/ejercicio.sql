-- =====================================================
-- Ejercicio 01 — DDL + DML integrado
-- =====================================================
-- Instrucciones: descomenta y completa cada paso, en orden.

-- 1. Crea la tabla tanks (id, name NOT NULL UNIQUE,
--    capacity_liters NOT NULL CHECK > 0)
-- CREATE TABLE tanks (
--     id INTEGER PRIMARY KEY,
--     name TEXT NOT NULL UNIQUE,
--     capacity_liters INTEGER NOT NULL CHECK (capacity_liters > 0)
-- );

-- 2. Crea la tabla species (id, common_name NOT NULL,
--    scientific_name UNIQUE, is_freshwater NOT NULL DEFAULT 1)
-- CREATE TABLE species (
--     id INTEGER PRIMARY KEY,
--     common_name TEXT NOT NULL,
--     scientific_name TEXT UNIQUE,
--     is_freshwater INTEGER NOT NULL DEFAULT 1
-- );

-- 3. Crea la tabla fish (id, name NOT NULL, birth_date,
--    tank_id NOT NULL FK, species_id NOT NULL FK)
-- CREATE TABLE fish (
--     id INTEGER PRIMARY KEY,
--     name TEXT NOT NULL,
--     birth_date TEXT,
--     tank_id INTEGER NOT NULL,
--     species_id INTEGER NOT NULL,
--     FOREIGN KEY (tank_id) REFERENCES tanks(id),
--     FOREIGN KEY (species_id) REFERENCES species(id)
-- );

-- 4. Inserta 2 tanques
-- INSERT INTO tanks (name, capacity_liters) VALUES
--     ('Tanque Tropical', 200),
--     ('Tanque Marino', 300);

-- 5. Inserta 2 especies
-- INSERT INTO species (common_name, scientific_name, is_freshwater) VALUES
--     ('Guppy', 'Poecilia reticulata', 1),
--     ('Pez payaso', 'Amphiprion ocellaris', 0);

-- 6. Inserta 3 peces, distribuidos entre los tanques y especies
-- INSERT INTO fish (name, birth_date, tank_id, species_id) VALUES
--     ('Bubbles', '2025-03-20', 1, 1),
--     ('Nemo', '2025-01-15', 2, 2),
--     ('Dory', NULL, 2, 2);

-- 7. Actualiza el nombre de un pez
-- UPDATE fish SET name = 'Dory Jr.' WHERE name = 'Dory';

-- 8. Verifica el resultado final
-- SELECT * FROM fish;
