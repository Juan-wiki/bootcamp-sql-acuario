-- =====================================================
-- Ejercicio 02 — Actualizar y eliminar registros
-- Dominio: Acuario 🐠
-- =====================================================

CREATE TABLE tanks (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    capacity_liters INTEGER NOT NULL
);

CREATE TABLE fish (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    tank_id INTEGER,
    FOREIGN KEY (tank_id) REFERENCES tanks(id)
);

INSERT INTO tanks (id, name, capacity_liters) VALUES
    (1, 'Tanque Tropical', 200),
    (2, 'Tanque de Cuarentena', 50);

INSERT INTO fish (id, name, tank_id) VALUES
    (1, 'Nemo', 1),
    (2, 'Dory', 1),
    (3, 'Pez Enfermo', 2);

    