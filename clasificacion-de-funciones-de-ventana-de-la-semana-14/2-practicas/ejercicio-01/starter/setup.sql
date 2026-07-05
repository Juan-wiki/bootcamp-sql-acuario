-- =====================================================
-- Ejercicio 01 — ROW_NUMBER y RANK básicos
-- Dominio: Acuario 🐠 — PostgreSQL 16
-- =====================================================

DROP TABLE IF EXISTS feedings;
DROP TABLE IF EXISTS fish;
DROP TABLE IF EXISTS tanks;

CREATE TABLE tanks (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL
);

CREATE TABLE fish (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    tank_id INTEGER REFERENCES tanks(id)
);

CREATE TABLE feedings (
    id SERIAL PRIMARY KEY,
    fish_id INTEGER NOT NULL REFERENCES fish(id),
    amount_grams REAL
);

INSERT INTO tanks (id, name) VALUES
    (1, 'Tanque Tropical'),
    (2, 'Tanque Marino');

INSERT INTO fish (id, name, tank_id) VALUES
    (1, 'Bubbles', 1),
    (2, 'Spark', 1),
    (3, 'Nemo', 2),
    (4, 'Dory', 2);

INSERT INTO feedings (fish_id, amount_grams) VALUES
    (1, 5.0), (1, 5.0),
    (2, 3.0),
    (3, 10.0),
    (4, 10.0);

-- Nota: Bubbles y Spark tienen totales distintos (10 vs 3);
-- Nemo y Dory empatan en 10 gramos cada uno — a propósito,
-- para ver el efecto de RANK y DENSE_RANK en ese tanque.
