-- =====================================================
-- Ejercicio 01 — LEAD y LAG para comparar filas
-- Dominio: Acuario 🐠 — PostgreSQL 16
-- =====================================================

DROP TABLE IF EXISTS feedings;
DROP TABLE IF EXISTS fish;

CREATE TABLE fish (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL
);

CREATE TABLE feedings (
    id SERIAL PRIMARY KEY,
    fish_id INTEGER NOT NULL REFERENCES fish(id),
    fed_at DATE NOT NULL,
    amount_grams REAL
);

INSERT INTO fish (id, name) VALUES
    (1, 'Nemo'),
    (2, 'Dory');

INSERT INTO feedings (fish_id, fed_at, amount_grams) VALUES
    (1, '2026-07-01', 2.0),
    (1, '2026-07-02', 2.5),
    (1, '2026-07-03', 2.2),
    (1, '2026-07-04', 3.0),
    (2, '2026-07-01', 3.0),
    (2, '2026-07-02', 3.5),
    (2, '2026-07-03', 3.1);
    