-- =====================================================
-- Ejercicio 02 — CASE WHEN y CTE combinados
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

INSERT INTO tanks (id, name, capacity_liters) VALUES
    (1, 'Tanque Chico', 50),
    (2, 'Tanque Tropical', 200),
    (3, 'Tanque Marino', 300),
    (4, 'Tanque Comunitario', 180);

INSERT INTO species (id, common_name, is_freshwater) VALUES
    (1, 'Guppy', 1),
    (2, 'Pez payaso', 0),
    (3, 'Betta', 1),
    (4, 'Tiburón punta blanca', 0);
    