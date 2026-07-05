-- =====================================================
-- Ejercicio 02 — Generación de secuencias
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
    (1, 'Bubbles'),
    (2, 'Nemo');

INSERT INTO feedings (fish_id, fed_at, amount_grams) VALUES
    (1, '2026-07-01', 2.0),
    (1, '2026-07-03', 2.2),
    (2, '2026-07-01', 3.0),
    (2, '2026-07-02', 3.1),
    (2, '2026-07-05', 2.9);

-- Nota: hay días sin ninguna alimentación registrada
-- (ej. 2026-07-02 para Bubbles, 2026-07-03 y 07-04 para Nemo)
-- a propósito, para detectarlos con la secuencia de fechas.
