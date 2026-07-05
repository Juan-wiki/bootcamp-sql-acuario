-- =====================================================
-- Ejercicio 01 — CTE simples y encadenados
-- Dominio: Acuario 🐠
-- =====================================================

CREATE TABLE fish (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL
);

CREATE TABLE feedings (
    id INTEGER PRIMARY KEY,
    fish_id INTEGER NOT NULL,
    amount_grams REAL,
    FOREIGN KEY (fish_id) REFERENCES fish(id)
);

INSERT INTO fish (id, name) VALUES
    (1, 'Bubbles'),
    (2, 'Nemo'),
    (3, 'Dory');

INSERT INTO feedings (id, fish_id, amount_grams) VALUES
    (1, 1, 2.0),
    (2, 1, 2.5),
    (3, 2, 6.0),
    (4, 2, 3.0),
    (5, 3, 1.0);
    