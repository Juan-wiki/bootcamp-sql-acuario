-- =====================================================
-- Ejercicio 01 — SOLUCIÓN
-- =====================================================

INSERT INTO tanks (name, capacity_liters) VALUES ('Tanque Comunitario', 180);

INSERT INTO species (common_name, scientific_name, is_freshwater) VALUES
    ('Betta', 'Betta splendens', 1),
    ('Tiburón punta blanca', 'Triaenodon obesus', 0),
    ('Molly', 'Poecilia sphenops', 1);

SELECT * FROM tanks;

SELECT * FROM species;