-- =====================================================
-- Ejercicio 02 — SELF JOIN para relaciones jerárquicas
-- Dominio: Acuario 🐠
-- =====================================================

CREATE TABLE fish (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    parent_fish_id INTEGER,
    FOREIGN KEY (parent_fish_id) REFERENCES fish(id)
);

INSERT INTO fish (id, name, parent_fish_id) VALUES
    (1, 'Nemo', NULL),
    (2, 'Coral', NULL),
    (3, 'Nemo Jr.', 1),
    (4, 'Coral Jr.', 2),
    (5, 'Bubbles Jr.', 1);

-- Nemo (1) y Coral (2) son generación fundadora (sin progenitor).
-- Nemo Jr. y Bubbles Jr. son crías de Nemo.
-- Coral Jr. es cría de Coral.
