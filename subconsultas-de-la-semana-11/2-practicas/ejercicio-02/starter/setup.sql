-- =====================================================
-- Ejercicio 02 — EXISTS y tabla derivada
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
    (3, 'Dory');

INSERT INTO feedings (id, fish_id, fed_at, amount_grams) VALUES
    (1, 1, '2026-07-01', 2.0),
    (2, 1, '2026-07-02', 2.5),
    (3, 2, '2026-07-01', 3.0),
    (4, 2, '2026-07-02', 3.2),
    (5, 2, '2026-07-03', 2.8);

-- Nota: Dory (id 3) nunca ha sido alimentado.
