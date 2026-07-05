-- =====================================================
-- Ejercicio 01 — Manejo de NULL
-- Dominio: Acuario 🐠
-- =====================================================

CREATE TABLE fish (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    birth_date TEXT,
    tank_id INTEGER
);

INSERT INTO fish (id, name, birth_date, tank_id) VALUES
    (1, 'Nemo', '2025-01-15', 1),
    (2, 'Dory', NULL, 1),
    (3, 'Bubbles', '2025-03-20', NULL),
    (4, 'Spark', NULL, NULL);
    