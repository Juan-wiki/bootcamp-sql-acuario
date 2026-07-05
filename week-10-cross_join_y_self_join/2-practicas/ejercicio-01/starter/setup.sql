-- =====================================================
-- Ejercicio 01 — CROSS JOIN para generar combinaciones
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

INSERT INTO tanks (id, name) VALUES
    (1, 'Tanque Tropical'),
    (2, 'Tanque Marino');

INSERT INTO species (id, common_name) VALUES
    (1, 'Guppy'),
    (2, 'Pez payaso'),
    (3, 'Betta');
    