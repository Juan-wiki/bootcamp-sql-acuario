-- =====================================================
-- Ejercicio 02 — SOLUCIÓN
-- =====================================================

CREATE TABLE tanks (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL UNIQUE,
    capacity_liters INTEGER NOT NULL CHECK (capacity_liters > 0)
);

CREATE TABLE fish (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    birth_date TEXT,
    tank_id INTEGER NOT NULL,
    FOREIGN KEY (tank_id) REFERENCES tanks(id)
);

PRAGMA foreign_keys = ON;

PRAGMA table_info(fish);

PRAGMA foreign_key_list(fish);

-- Esta consulta debe fallar (a propósito), porque 'name' es NOT NULL:
-- INSERT INTO tanks (id, capacity_liters) VALUES (1, 100);
