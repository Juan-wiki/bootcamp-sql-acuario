-- =====================================================
-- Ejercicio 02 — LEFT JOIN y detección de huérfanos
-- Dominio: Acuario 🐠
-- =====================================================

CREATE TABLE fish (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL
);

CREATE TABLE feedings (
    id INTEGER PRIMARY KEY,
    fish_id INTEGER NOT NULL,
    fed_at TEXT NOT NULL,
    amount_grams REAL,
    FOREIGN KEY (fish_id) REFERENCES fish(id)
);

INSERT INTO fish (id, name) VALUES
    (1, 'Bubbles'),
    (2, 'Nemo'),
    (3, 'Dory'),
    (4, 'Spark');

INSERT INTO feedings (id, fish_id, fed_at, amount_grams) VALUES
    (1, 1, '2026-07-01', 2.0),
    (2, 1, '2026-07-02', 2.2),
    (3, 2, '2026-07-01', 3.0);

-- Nota: Dory (id 3) y Spark (id 4) nunca han sido alimentados
-- (no tienen filas en feedings) — a propósito, para el ejercicio.
