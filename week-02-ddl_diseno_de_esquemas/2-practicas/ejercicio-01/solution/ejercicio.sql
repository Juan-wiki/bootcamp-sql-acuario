-- =====================================================
-- Ejercicio 01 — SOLUCIÓN
-- =====================================================

CREATE TABLE tanks (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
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
    tank_id INTEGER,
    species_id INTEGER,
    FOREIGN KEY (tank_id) REFERENCES tanks(id),
    FOREIGN KEY (species_id) REFERENCES species(id)
);

CREATE TABLE feedings (
    id INTEGER PRIMARY KEY,
    fish_id INTEGER NOT NULL,
    fed_at TEXT NOT NULL,
    amount_grams REAL CHECK (amount_grams > 0),
    FOREIGN KEY (fish_id) REFERENCES fish(id)
);

-- =====================================================
-- Ejercicio 02 — SOLUCIÓN
-- =====================================================

ALTER TABLE species ADD COLUMN scientific_name TEXT;

ALTER TABLE fish ADD COLUMN birth_date TEXT;

CREATE TABLE feedings (
    id INTEGER PRIMARY KEY,
    fish_id INTEGER NOT NULL,
    fed_at TEXT NOT NULL,
    amount_grams REAL CHECK (amount_grams > 0),
    FOREIGN KEY (fish_id) REFERENCES fish(id)
);

ALTER TABLE tanks RENAME TO aquarium_tanks;

DROP TABLE IF EXISTS feedings;