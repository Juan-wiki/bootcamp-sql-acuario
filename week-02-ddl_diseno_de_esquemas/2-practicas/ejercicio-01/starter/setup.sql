-- =====================================================
-- Ejercicio 01 — Crear un esquema desde cero
-- Dominio: Acuario 🐠
-- =====================================================
-- Este ejercicio parte de una base de datos vacía.
-- Tu tarea es crear las tablas tú mismo en ejercicio.sql

-- =====================================================
-- Ejercicio 02 — Modificar tablas existentes
-- Dominio: Acuario 🐠
-- =====================================================
-- Partimos de un esquema ya creado, sin algunas columnas
-- que necesitamos agregar.

CREATE TABLE tanks (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    capacity_liters INTEGER NOT NULL CHECK (capacity_liters > 0)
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
    (1, 'Tanque Tropical', 200);

INSERT INTO species (id, common_name, is_freshwater) VALUES
    (1, 'Guppy', 1);

INSERT INTO fish (id, name, tank_id, species_id) VALUES
    (1, 'Bubbles', 1, 1);