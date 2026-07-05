-- =====================================================
-- Ejercicio 02 — Informes con filtros y agregación
-- Dominio: Acuario 🐠
-- =====================================================

CREATE TABLE tanks (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    capacity_liters INTEGER NOT NULL
);

CREATE TABLE species (
    id INTEGER PRIMARY KEY,
    common_name TEXT NOT NULL,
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
    fish_id INTEGER NOT NULL,
    fed_at TEXT NOT NULL,
    amount_grams REAL,
    FOREIGN KEY (fish_id) REFERENCES fish(id)
);

INSERT INTO tanks (id, name, capacity_liters) VALUES
    (1, 'Tanque Tropical', 200),
    (2, 'Tanque Marino', 300),
    (3, 'Tanque de Agua Fría', 100);

INSERT INTO species (id, common_name, is_freshwater) VALUES
    (1, 'Guppy', 1),
    (2, 'Pez payaso', 0),
    (3, 'Betta', 1);

INSERT INTO fish (id, name, birth_date, tank_id, species_id) VALUES
    (1, 'Bubbles', '2025-03-20', 1, 1),
    (2, 'Nemo', '2025-01-15', 2, 2),
    (3, 'Dory', NULL, 2, 2),
    (4, 'Spark', '2025-06-01', 1, 3),
    (5, 'Coral', '2024-09-10', 2, 2);

INSERT INTO feedings (id, fish_id, fed_at, amount_grams) VALUES
    (1, 1, '2026-07-01', 2.0),
    (2, 2, '2026-07-01', 3.0),
    (3, 2, '2026-07-02', 3.5),
    (4, 4, '2026-07-01', 1.5),
    (5, 5, '2026-07-02', 2.8);
    