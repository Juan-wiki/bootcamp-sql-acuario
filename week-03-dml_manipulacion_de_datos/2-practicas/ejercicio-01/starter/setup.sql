-- =====================================================
-- Ejercicio 01 — Insertar y consultar datos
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
    scientific_name TEXT UNIQUE,
    is_freshwater INTEGER NOT NULL DEFAULT 1
);

