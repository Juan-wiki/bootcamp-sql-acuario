-- =====================================================
-- Ejercicio 01 — Árbol jerárquico de peces
-- Dominio: Acuario 🐠 — PostgreSQL 16
-- =====================================================

DROP TABLE IF EXISTS fish;

CREATE TABLE fish (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    parent_fish_id INTEGER REFERENCES fish(id)
);

INSERT INTO fish (id, name, parent_fish_id) VALUES
    (1, 'Nemo', NULL),
    (2, 'Coral', NULL),
    (3, 'Nemo Jr.', 1),
    (4, 'Coral Jr.', 2),
    (5, 'Bubbles Jr.', 1),
    (6, 'Nemo III', 3),
    (7, 'Nemo IV', 6);

-- Cadena genealógica: Nemo -> Nemo Jr. -> Nemo III -> Nemo IV
-- (4 generaciones), útil para probar la recursión en profundidad.

SELECT setval('fish_id_seq', (SELECT MAX(id) FROM fish));
