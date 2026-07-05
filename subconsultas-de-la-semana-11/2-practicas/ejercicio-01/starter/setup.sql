-- =====================================================
-- Ejercicio 01 — Subconsulta escalar + IN/NOT IN
-- Dominio: Acuario 🐠
-- =====================================================

CREATE TABLE tanks (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    capacity_liters INTEGER NOT NULL
);

CREATE TABLE species (
    id INTEGER PRIMARY KEY,
    common_name TEXT NOT NULL,
    is_freshwater INTEGER NOT NULL DEFAULT 1
);

CREATE TABLE fish (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    tank_id INTEGER,
    species_id INTEGER,
    FOREIGN KEY (tank_id) REFERENCES tanks(id),
    FOREIGN KEY (species_id) REFERENCES species(id)
);

INSERT INTO tanks (id, name, capacity_liters) VALUES
    (1, 'Tanque Tropical', 200),
    (2, 'Tanque Marino', 300),
    (3, 'Tanque de Cuarentena', 50);

INSERT INTO species (id, common_name, is_freshwater) VALUES
    (1, 'Guppy', 1),
    (2, 'Pez payaso', 0);

INSERT INTO fish (id, name, tank_id, species_id) VALUES
    (1, 'Bubbles', 1, 1),
    (2, 'Nemo', 2, 2),
    (3, 'Dory', 2, 2);

-- Nota: el tanque 3 (Cuarentena) no tiene ningún pez asignado.
