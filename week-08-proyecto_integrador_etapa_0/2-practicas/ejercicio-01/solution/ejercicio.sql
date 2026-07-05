-- =====================================================
-- Ejercicio 01 — SOLUCIÓN
-- =====================================================

CREATE TABLE tanks (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL UNIQUE,
    capacity_liters INTEGER NOT NULL CHECK (capacity_liters > 0)
);

CREATE TABLE species (
    id INTEGER PRIMARY KEY,
    common_name TEXT NOT NULL,
    scientific_name TEXT UNIQUE,
    is_freshwater INTEGER NOT NULL DEFAULT 1
);

CREATE TABLE fish (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    birth_date TEXT,
    tank_id INTEGER NOT NULL,
    species_id INTEGER NOT NULL,
    FOREIGN KEY (tank_id) REFERENCES tanks(id),
    FOREIGN KEY (species_id) REFERENCES species(id)
);

INSERT INTO tanks (name, capacity_liters) VALUES
    ('Tanque Tropical', 200),
    ('Tanque Marino', 300);

INSERT INTO species (common_name, scientific_name, is_freshwater) VALUES
    ('Guppy', 'Poecilia reticulata', 1),
    ('Pez payaso', 'Amphiprion ocellaris', 0);

INSERT INTO fish (name, birth_date, tank_id, species_id) VALUES
    ('Bubbles', '2025-03-20', 1, 1),
    ('Nemo', '2025-01-15', 2, 2),
    ('Dory', NULL, 2, 2);

UPDATE fish SET name = 'Dory Jr.' WHERE name = 'Dory';

SELECT * FROM fish;
