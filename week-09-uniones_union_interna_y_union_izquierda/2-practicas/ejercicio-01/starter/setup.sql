-- =====================================================
-- Ejercicio 01 — INNER JOIN básico y multi-tabla
-- Dominio: Acuario 🐠
-- =====================================================

CREATE TABLE tanks (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL
);

CREATE TABLE species (
    id INTEGER PRIMARY KEY,
    common_name TEXT NOT NULL
);

CREATE TABLE fish (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    tank_id INTEGER,
    species_id INTEGER,
    FOREIGN KEY (tank_id) REFERENCES tanks(id),
    FOREIGN KEY (species_id) REFERENCES species(id)
);

INSERT INTO tanks (id, name) VALUES
    (1, 'Tanque Tropical'),
    (2, 'Tanque Marino');

INSERT INTO species (id, common_name) VALUES
    (1, 'Guppy'),
    (2, 'Pez payaso');

INSERT INTO fish (id, name, tank_id, species_id) VALUES
    (1, 'Bubbles', 1, 1),
    (2, 'Nemo', 2, 2),
    (3, 'Dory', 2, 2);
    