-- =====================================================
-- Ejercicio 01 — Explorar una base de datos existente
-- Dominio: Acuario 🐠
-- =====================================================
-- Este script crea una base de datos de ejemplo ya con
-- datos, para que la explores (no necesitas escribir
-- nada aquí, solo ejecutarlo).

CREATE TABLE tanks (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    capacity_liters INTEGER NOT NULL
);

CREATE TABLE species (
    id INTEGER PRIMARY KEY,
    common_name TEXT NOT NULL,
    scientific_name TEXT,
    is_freshwater INTEGER NOT NULL DEFAULT 1
);

CREATE TABLE fish (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    birth_date TEXT,
    tank_id INTEGER,
    species_id INTEGER,
    FOREIGN KEY (tank_id) REFERENCES tanks(id),
    FOREIGN KEY (species_id) REFERENCES species(id)
);

CREATE TABLE feedings (
    id INTEGER PRIMARY KEY,
    fish_id INTEGER,
    fed_at TEXT NOT NULL,
    food_type TEXT NOT NULL,
    amount_grams REAL,
    FOREIGN KEY (fish_id) REFERENCES fish(id)
);

INSERT INTO tanks (id, name, capacity_liters) VALUES
    (1, 'Tanque Tropical', 200),
    (2, 'Tanque de Agua Fría', 150),
    (3, 'Tanque de Cuarentena', 50);

INSERT INTO species (id, common_name, scientific_name, is_freshwater) VALUES
    (1, 'Pez payaso', 'Amphiprion ocellaris', 0),
    (2, 'Guppy', 'Poecilia reticulata', 1),
    (3, 'Pez ángel', 'Pterophyllum scalare', 1);

INSERT INTO fish (id, name, birth_date, tank_id, species_id) VALUES
    (1, 'Nemo', '2025-01-15', 1, 1),
    (2, 'Dory', '2024-11-02', 1, 1),
    (3, 'Bubbles', '2025-03-20', 2, 2),
    (4, 'Ángel', '2024-08-10', 2, 3);

INSERT INTO feedings (id, fish_id, fed_at, food_type, amount_grams) VALUES
    (1, 1, '2026-07-01', 'Escamas', 2.5),
    (2, 2, '2026-07-01', 'Escamas', 2.5),
    (3, 3, '2026-07-02', 'Pellets', 1.0),
    (4, 4, '2026-07-02', 'Escamas', 3.0);
