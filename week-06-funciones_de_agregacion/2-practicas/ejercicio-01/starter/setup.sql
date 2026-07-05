-- =====================================================
-- Ejercicio 01 — Agregación básica
-- Dominio: Acuario 🐠
-- =====================================================

CREATE TABLE tanks (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    capacity_liters INTEGER NOT NULL
);

CREATE TABLE fish (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    birth_date TEXT,
    tank_id INTEGER,
    FOREIGN KEY (tank_id) REFERENCES tanks(id)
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
    (2, 'Tanque de Agua Fría', 100),
    (3, 'Tanque Marino', 300);

INSERT INTO fish (id, name, birth_date, tank_id) VALUES
    (1, 'Nemo', '2025-01-15', 3),
    (2, 'Dory', '2024-11-02', 3),
    (3, 'Bubbles', '2025-03-20', 1),
    (4, 'Spark', '2025-06-01', 1),
    (5, 'Coral', '2024-09-10', 3);

INSERT INTO feedings (id, fish_id, fed_at, amount_grams) VALUES
    (1, 1, '2026-07-01', 2.5),
    (2, 1, '2026-07-02', 3.0),
    (3, 2, '2026-07-01', 2.0),
    (4, 3, '2026-07-01', 1.5),
    (5, 4, '2026-07-01', 1.0),
    (6, 5, '2026-07-02', 2.8);