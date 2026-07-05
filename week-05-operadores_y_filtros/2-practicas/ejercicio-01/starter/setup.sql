-- =====================================================
-- Ejercicio 01 — BETWEEN e IN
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
    birth_date TEXT,
    tank_id INTEGER,
    species_id INTEGER,
    FOREIGN KEY (tank_id) REFERENCES tanks(id),
    FOREIGN KEY (species_id) REFERENCES species(id)
);

INSERT INTO tanks (id, name, capacity_liters) VALUES
    (1, 'Tanque Tropical', 200),
    (2, 'Tanque de Agua Fría', 100),
    (3, 'Tanque Marino', 300),
    (4, 'Tanque de Cuarentena', 50);

INSERT INTO species (id, common_name, is_freshwater) VALUES
    (1, 'Pez payaso', 0),
    (2, 'Guppy', 1),
    (3, 'Betta', 1),
    (4, 'Tiburón punta blanca', 0);

INSERT INTO fish (id, name, birth_date, tank_id, species_id) VALUES
    (1, 'Nemo', '2025-01-15', 3, 1),
    (2, 'Dory', '2024-11-02', 3, 1),
    (3, 'Bubbles', '2025-03-20', 1, 2),
    (4, 'Spark', '2025-06-01', 1, 3),
    (5, 'Coral', '2024-09-10', 3, 1),
    (6, 'Shark', '2025-02-14', 3, 4);
    